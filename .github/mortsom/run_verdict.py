"""Verdict entry point (docs/MORTSOM_PR_E2E_SPEC.md § 7).

Runs from mortsom-verdict.yml on `workflow_run`, from a checkout of `main`.
It never checks out or runs pull request code: artifacts are downloaded as
data (size-limited JSON inside zip files) and the pull request, its files
and the baselines come from the API. Standard library only.
"""

import io
import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request
import zipfile
from pathlib import Path

import select_scenarios
import verdict

GATE = Path(__file__).resolve().parent
BOT_LOGIN = "github-actions[bot]"
PER_PAGE = 100
MAX_JSON = 2_000_000
MAX_ARTIFACT = 50_000_000
MAX_FILES = 500
API_FILE_LIMIT = 3000
GATE_PATHS = (".github/mortsom/", ".github/workflows/mortsom-")
BASELINE_WORKFLOW = "mortsom-baseline.yml"


REDIRECTS = (301, 302, 303, 307, 308)


class _KeepRedirect(urllib.request.HTTPRedirectHandler):
    """Surfaces a redirect as an HTTPError instead of following it."""

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        return None


_NO_REDIRECT = urllib.request.build_opener(_KeepRedirect)


class GitHub:
    def __init__(self, repo, token, api="https://api.github.com"):
        self.repo, self.token, self.api = repo, token, api

    def _open(self, url, method="GET", body=None, accept="application/vnd.github+json"):
        data = json.dumps(body).encode() if body is not None else None
        req = urllib.request.Request(url, data=data, method=method, headers={
            "Authorization": f"Bearer {self.token}", "Accept": accept,
            "X-GitHub-Api-Version": "2022-11-28"})
        with urllib.request.urlopen(req, timeout=60) as resp:
            return resp.read()

    def _download(self, url):
        """The bytes behind an API download URL. The API answers with a
        redirect to signed blob storage, which refuses a request that also
        carries the token (HTTP 401) — and urllib would forward it — so the
        redirect is followed by hand, without the token."""
        req = urllib.request.Request(url, headers={
            "Authorization": f"Bearer {self.token}", "X-GitHub-Api-Version": "2022-11-28"})
        try:
            with _NO_REDIRECT.open(req, timeout=60) as resp:
                return resp.read()
        except urllib.error.HTTPError as e:
            location = e.headers.get("Location") if e.code in REDIRECTS else None
            if not location:
                raise
        with urllib.request.urlopen(urllib.parse.urljoin(url, location), timeout=60) as resp:
            return resp.read()

    def request(self, method, path, body=None, params=None):
        url = self.api + path + ("?" + urllib.parse.urlencode(params) if params else "")
        payload = self._open(url, method, body)
        return json.loads(payload) if payload else None

    def paginate(self, path, key=None, params=None, limit=1000):
        items, page = [], 1
        while len(items) < limit:
            batch = self.request("GET", path, params={**(params or {}), "per_page": PER_PAGE, "page": page})
            batch = batch[key] if key else batch
            items += batch
            if len(batch) < PER_PAGE:
                break
            page += 1
        return items

    def artifact_json(self, artifact):
        """{filename: parsed JSON} of one artifact. It comes from a run of
        untrusted code: oversized artifacts and files are skipped, and a file
        that fails to parse is dropped, never raised."""
        if artifact.get("size_in_bytes", 0) > MAX_ARTIFACT:
            print(f"::warning::artifact {artifact['name']} is too large; ignored", file=sys.stderr)
            return {}
        out = {}
        try:
            raw = self._download(artifact["archive_download_url"])
            with zipfile.ZipFile(io.BytesIO(raw)) as z:
                for info in z.infolist()[:MAX_FILES]:
                    if not info.filename.endswith(".json") or info.file_size > MAX_JSON:
                        continue
                    try:
                        out[info.filename] = json.loads(z.read(info))
                    except Exception as e:  # noqa: BLE001 - untrusted content
                        print(f"::warning::unparsable {info.filename}: {type(e).__name__}", file=sys.stderr)
        except (zipfile.BadZipFile, OSError) as e:
            print(f"::warning::cannot read artifact {artifact['name']}: {e}", file=sys.stderr)
        return out

    def run_artifacts(self, run_id):
        arts = self.paginate(f"/repos/{self.repo}/actions/runs/{run_id}/artifacts", key="artifacts")
        return {a["name"]: a for a in arts if not a.get("expired")}


def find_pull(gh, run):
    """The open pull request whose head is still the run's head commit; a
    run of an older head must not overwrite the newer verdict."""
    candidates = [gh.request("GET", f"/repos/{gh.repo}/pulls/{pr['number']}")
                  for pr in run.get("pull_requests") or []]
    candidates += gh.request("GET", f"/repos/{gh.repo}/commits/{run['head_sha']}/pulls") or []
    for pr in candidates:
        if pr and pr["head"]["sha"] == run["head_sha"] and pr["state"] == "open":
            return pr
    return None


def summaries(gh, artifacts, names):
    docs = []
    for name in names:
        if name in artifacts:
            docs += [d for d in gh.artifact_json(artifacts[name]).values() if isinstance(d, dict)]
    return docs


def _stack_jobs(jobs, stack):
    return [j for j in jobs if j["name"].startswith(f"{stack} /")]


def _stack_measured(jobs, stack, results):
    """The stack's job finished and left results. A job that failed before
    its run step (toolchain, app build, stack) leaves no summaries."""
    mine = _stack_jobs(jobs, stack)
    return bool(mine) and all(j.get("conclusion") in ("success", "failure") for j in mine) and bool(results)


def run_complete(gh, run_id, selection, results_by_stack):
    """Every suite job that had scenarios finished and left results: an
    incomplete run is not a set of regressions."""
    jobs = gh.paginate(f"/repos/{gh.repo}/actions/runs/{run_id}/jobs", key="jobs")
    return all(
        _stack_measured(jobs, stack, results_by_stack.get(stack))
        for stack in select_scenarios.STACKS if selection.get(stack)
    )


def baseline_complete(gh, run_id, results_by_stack):
    """Every suite job the baseline started left results. A stack with no job
    was never measured (a baseline from before the job existed) and is fine;
    one whose job died is a failed measurement, so the run is no reference."""
    jobs = gh.paginate(f"/repos/{gh.repo}/actions/runs/{run_id}/jobs", key="jobs")
    return all(
        _stack_measured(jobs, stack, results_by_stack.get(stack))
        for stack in select_scenarios.STACKS
        if any(j.get("conclusion") != "skipped" for j in _stack_jobs(jobs, stack))
    )


def first_parents(gh, sha, depth):
    out = []
    for _ in range(depth + 1):
        out.append(sha)
        commit = gh.request("GET", f"/repos/{gh.repo}/commits/{sha}")
        parents = commit.get("parents") or []
        if not parents:
            break
        sha = parents[0]["sha"]
    return out


BASELINE_RUNS = 20


def measured_baselines(gh, settings):
    """{app commit: (run, results)} of recent baselines with the pinned
    Mortsom. A baseline builds `main` by name, which may have moved since
    the run was queued, so it is keyed by the commit Mortsom recorded as
    built, not by the workflow's head; a run whose stacks built different
    commits is discarded, and so is one with a suite job that left no
    results, so that an older complete run of the same commit is kept."""
    runs = gh.paginate(f"/repos/{gh.repo}/actions/workflows/{BASELINE_WORKFLOW}/runs", key="workflow_runs",
                       params={"branch": "main", "status": "completed"}, limit=BASELINE_RUNS)
    by_rev = {}
    for run in runs[:BASELINE_RUNS]:
        arts = gh.run_artifacts(run["id"])
        meta_files = gh.artifact_json(arts["mortsom-baseline-meta"]) if "mortsom-baseline-meta" in arts else {}
        meta = next(iter(meta_files.values()), {})
        if not isinstance(meta, dict) or meta.get("mortsom_ref") != settings["mortsom_ref"]:
            continue
        docs_by_stack = {s: summaries(gh, arts, [f"mortsom-baseline-{s}"]) for s in select_scenarios.STACKS}
        docs = [d for stack_docs in docs_by_stack.values() for d in stack_docs]
        revs = verdict.built_revisions(docs)
        results = verdict.normalize(docs)
        if len(revs) != 1 or not results:
            continue
        rev = revs.pop()
        if rev in by_rev:
            continue
        if baseline_complete(gh, run["id"], {s: verdict.normalize(d) for s, d in docs_by_stack.items()}):
            by_rev[rev] = (run, results)
    return by_rev


def baselines(gh, merge_base, settings):
    """(reference results, history, meta) of § 7.1."""
    walk = first_parents(gh, merge_base, settings["baseline_max_distance"])
    by_rev = measured_baselines(gh, settings)
    found = []
    for distance, sha in enumerate(walk):
        if sha in by_rev and len(found) < settings["stability_window"]:
            run, results = by_rev[sha]
            found.append({"sha": sha, "distance": distance, "url": run["html_url"], "results": results})
    if not found:
        return None, [], {}
    return found[0]["results"], [f["results"] for f in found], found[0]


def apply(gh, number, labels, v, body):
    for label in verdict.VERDICT_LABELS:
        if label in labels and label != v.label:
            remove_label(gh, number, label)
    if v.label and v.label not in labels:
        gh.request("POST", f"/repos/{gh.repo}/issues/{number}/labels", {"labels": [v.label]})
    if "mortsom:run" in labels:
        remove_label(gh, number, "mortsom:run")
    mine = [c for c in gh.paginate(f"/repos/{gh.repo}/issues/{number}/comments")
            if c["user"]["login"] == BOT_LOGIN and c["body"].startswith(verdict.MARKER)]
    if v.verdict == "not-applicable":
        # Nothing the gate maps changed (or mortsom:skip): no comment, and a
        # previous one would only describe a run that no longer applies.
        for c in mine:
            try:
                gh.request("DELETE", f"/repos/{gh.repo}/issues/comments/{c['id']}")
            except urllib.error.HTTPError as e:
                if e.code != 404:  # another verdict run already deleted it
                    raise
        return
    if not mine:
        gh.request("POST", f"/repos/{gh.repo}/issues/{number}/comments", {"body": body})
    elif mine[0]["body"] != body:
        gh.request("PATCH", f"/repos/{gh.repo}/issues/comments/{mine[0]['id']}", {"body": body})


def remove_label(gh, number, label):
    try:
        gh.request("DELETE", f"/repos/{gh.repo}/issues/{number}/labels/{urllib.parse.quote(label)}")
    except urllib.error.HTTPError as e:
        if e.code != 404:
            raise


def evaluate(gh, run, pull):
    gate_map = select_scenarios.load_map(GATE / "map.toml")
    catalog = select_scenarios.load_catalog(GATE / "scenarios.json")
    settings = gate_map["settings"]
    files = []
    listed = gh.paginate(f"/repos/{gh.repo}/pulls/{pull['number']}/files", limit=API_FILE_LIMIT)
    if len(listed) >= API_FILE_LIMIT:
        selection = {"mode": "error", "error": "the API lists at most 3,000 changed files",
                     **select_scenarios.empty_lists()}
        return selection, verdict.decide(selection, {}, None, [], settings), {}
    for f in listed:
        files.append(f["filename"])
        if f.get("previous_filename"):
            files.append(f["previous_filename"])
    try:
        selection = select_scenarios.select(files, gate_map, catalog)
    except select_scenarios.SelectionError as e:
        selection = {"mode": "error", "error": str(e), **select_scenarios.empty_lists()}
    labels = tuple(label["name"] for label in pull.get("labels", []))
    if "mortsom:skip" in labels:
        return selection, verdict.Verdict("not-applicable", "mortsom:skip"), {}
    if selection["mode"] in ("none", "error"):
        return selection, verdict.decide(selection, {}, None, [], settings, labels=labels), {}
    artifacts = gh.run_artifacts(run["id"])
    by_stack = {s: verdict.normalize(summaries(gh, artifacts, [f"mortsom-pr-{s}"]))
                for s in select_scenarios.STACKS}
    pr_results = {name: r for results in by_stack.values() for name, r in results.items()}
    merge_base = gh.request("GET", f"/repos/{gh.repo}/compare/main...{run['head_sha']}")["merge_base_commit"]["sha"]
    reference, history, base = baselines(gh, merge_base, settings)
    v = verdict.decide(
        selection, pr_results, reference, history, settings, labels=labels,
        gate_modified=any(p.startswith(GATE_PATHS) for p in files),
        run_complete=run_complete(gh, run["id"], selection, by_stack))
    ctx = {"head_sha": run["head_sha"], "mortsom_ref": settings["mortsom_ref"], "run_url": run["html_url"],
           "baseline_sha": base.get("sha", ""), "distance": base.get("distance"), "baseline_url": base.get("url")}
    return selection, v, ctx


def main():
    event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text())
    run = event["workflow_run"]
    gh = GitHub(os.environ["GITHUB_REPOSITORY"], os.environ["GITHUB_TOKEN"])
    pull = find_pull(gh, run)
    if pull is None:
        print(f"No open pull request has head {run['head_sha']}; nothing to report.")
        return 0
    labels = tuple(label["name"] for label in pull.get("labels", []))
    if run.get("conclusion") in ("skipped", "cancelled") and "mortsom:skip" not in labels:
        # Draft, Dependabot, an unrelated label event, or a run a newer push
        # cancelled: the current verdict stands. With mortsom:skip the run is
        # skipped too, and the verdict labels are cleared below.
        print(f"The pull request run was {run['conclusion']}; the verdict is unchanged.")
        return 0
    selection, v, ctx = evaluate(gh, run, pull)
    body = verdict.render_comment(v, selection, ctx)
    apply(gh, pull["number"], labels, v, body)
    report = f"## Mortsom verdict for #{pull['number']}: {v.verdict}\n\n{body}\n"
    print(report)
    if os.environ.get("GITHUB_STEP_SUMMARY"):
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a") as f:
            f.write(report)
    return 0


if __name__ == "__main__":
    sys.exit(main())
