"""Tests for run_verdict.py with a fake GitHub client."""

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import run_verdict as rv  # noqa: E402
import verdict  # noqa: E402

SETTINGS = {"baseline_max_distance": 3, "stability_window": 2, "mortsom_ref": "pin",
            "min_scenarios": 4, "close_ratio": 0.5}


def summary(rev=None, **outcomes):
    doc = {"results": [{"name": n, "attempts": 1, "outcome": {"outcome": o}} for n, o in outcomes.items()]}
    if rev:
        doc["app_build"] = {"remote_selection": {"revision": rev}}
    return doc


class FakeGitHub:
    repo = "MostroP2P/app"

    def __init__(self, jobs=(), commits=None, runs=(), artifacts=None, files=(), comments=(), run_jobs=None):
        self.jobs, self.commits, self.runs = list(jobs), commits or {}, list(runs)
        self.run_jobs = run_jobs or {}
        self.artifacts, self.files, self.comments = artifacts or {}, list(files), list(comments)
        self.calls = []

    def paginate(self, path, key=None, params=None, limit=1000):
        if path.endswith("/jobs"):
            run_id = int(path.rsplit("/", 2)[1])
            return self.run_jobs.get(run_id, self.jobs)
        if "/workflows/" in path:
            return self.runs
        if path.endswith("/files"):
            return self.files
        if path.endswith("/comments"):
            return self.comments
        raise AssertionError(path)

    def request(self, method, path, body=None, params=None):
        self.calls.append((method, path, body))
        if method == "GET" and "/commits/" in path:
            sha = path.rsplit("/", 1)[1]
            parent = self.commits.get(sha)
            return {"parents": [{"sha": parent}] if parent else []}
        return None

    def run_artifacts(self, run_id):
        return {name: {"name": name, "run": run_id} for (rid, name) in self.artifacts if rid == run_id}

    def artifact_json(self, artifact):
        return self.artifacts[(artifact["run"], artifact["name"])]


class TestRunComplete(unittest.TestCase):
    def test_finished_suite_jobs_are_complete(self):
        gh = FakeGitHub(jobs=[{"name": "plain / mobile-v2 on Linux (x)", "conclusion": "failure"}])
        self.assertTrue(rv.run_complete(gh, 1, {"plain": ["a"], "bond": []}, {"plain": {"a": {}}}))

    def test_a_failed_job_without_results_is_incomplete(self):
        gh = FakeGitHub(jobs=[{"name": "plain / mobile-v2 on Linux (x)", "conclusion": "failure"}])
        self.assertFalse(rv.run_complete(gh, 1, {"plain": ["a"], "bond": []}, {"plain": {}}))

    def test_the_wallet_job_counts_like_the_others(self):
        gh = FakeGitHub(jobs=[{"name": "plain / mobile-v2 on Linux (x)", "conclusion": "success"}])
        selection = {"plain": ["a"], "bond": [], "wallet": ["w"]}
        self.assertFalse(rv.run_complete(gh, 1, selection, {"plain": {"a": {}}}))
        gh = FakeGitHub(jobs=[{"name": "plain / mobile-v2 on Linux (x)", "conclusion": "success"},
                              {"name": "wallet / mobile-v2 on Linux (x)", "conclusion": "failure"}])
        self.assertTrue(rv.run_complete(gh, 1, selection, {"plain": {"a": {}}, "wallet": {"w": {}}}))

    def test_cancelled_or_absent_suite_job_is_incomplete(self):
        gh = FakeGitHub(jobs=[{"name": "plain / mobile-v2 on Linux (x)", "conclusion": "cancelled"}])
        self.assertFalse(rv.run_complete(gh, 1, {"plain": ["a"], "bond": []}, {"plain": {"a": {}}}))
        self.assertFalse(rv.run_complete(FakeGitHub(), 1, {"plain": [], "bond": ["b"]}, {"bond": {"b": {}}}))


class TestFindPull(unittest.TestCase):
    def test_a_run_of_an_older_head_finds_no_pull_request(self):
        class GH(FakeGitHub):
            def request(self, method, path, body=None, params=None):
                if path.endswith("/pulls/7"):
                    return {"number": 7, "state": "open", "head": {"sha": "new"}}
                return []
        self.assertIsNone(rv.find_pull(GH(), {"head_sha": "old", "pull_requests": [{"number": 7}]}))


class TestBaselines(unittest.TestCase):
    def gh(self, meta_ref="pin", bond_rev=None):
        commits = {"m0": "m1", "m1": "m2", "m2": "m3"}
        # Run 11 was triggered by m9 but built m1 (main moved while queued).
        runs = [{"id": 11, "head_sha": "m9", "html_url": "u11"}, {"id": 12, "head_sha": "m2", "html_url": "u12"}]
        artifacts = {}
        for rid, rev, outcome in ((11, "m1", "passed"), (12, "m2", "failed")):
            artifacts[(rid, "mortsom-baseline-meta")] = {"meta.json": {"sha": "x", "mortsom_ref": meta_ref}}
            artifacts[(rid, "mortsom-baseline-plain")] = {"r.json": summary(rev=rev, a=outcome)}
        if bond_rev:
            artifacts[(11, "mortsom-baseline-bond")] = {"b.json": summary(rev=bond_rev, b="passed")}
        return FakeGitHub(commits=commits, runs=runs, artifacts=artifacts)

    def test_baselines_are_keyed_by_the_built_commit(self):
        ref, history, base = rv.baselines(self.gh(), "m0", SETTINGS)
        self.assertEqual((base["sha"], base["url"]), ("m1", "u11"))

    def test_a_run_whose_stacks_built_different_commits_is_discarded(self):
        ref, history, base = rv.baselines(self.gh(bond_rev="m7"), "m0", SETTINGS)
        self.assertEqual(base["sha"], "m2")

    def test_most_recent_baseline_on_the_first_parent_walk_is_the_reference(self):
        ref, history, base = rv.baselines(self.gh(), "m0", SETTINGS)
        self.assertEqual(ref["a"]["outcome"], "passed")
        self.assertEqual((base["sha"], base["distance"], len(history)), ("m1", 1, 2))

    def test_a_run_whose_wallet_job_left_no_results_does_not_hide_an_older_one(self):
        commits = {"m0": "m1", "m1": "m2"}
        runs = [{"id": 21, "head_sha": "m1", "html_url": "u21"}, {"id": 22, "head_sha": "m1", "html_url": "u22"}]
        artifacts = {}
        for rid in (21, 22):
            artifacts[(rid, "mortsom-baseline-meta")] = {"meta.json": {"sha": "x", "mortsom_ref": "pin"}}
            artifacts[(rid, "mortsom-baseline-plain")] = {"r.json": summary(rev="m1", a="passed")}
        artifacts[(22, "mortsom-baseline-wallet")] = {"w.json": summary(rev="m1", w="passed")}
        jobs = lambda wallet: [{"name": "plain / mobile-v2 on Linux (main)", "conclusion": "success"},
                               {"name": "wallet / mobile-v2 on Linux (main)", "conclusion": wallet}]
        gh = FakeGitHub(commits=commits, runs=runs, artifacts=artifacts,
                        run_jobs={21: jobs("failure"), 22: jobs("success")})
        ref, history, base = rv.baselines(gh, "m0", SETTINGS)
        self.assertEqual((base["url"], sorted(ref)), ("u22", ["a", "w"]))

    def test_a_baseline_from_before_the_wallet_job_still_counts(self):
        commits = {"m0": "m1"}
        artifacts = {(31, "mortsom-baseline-meta"): {"meta.json": {"sha": "x", "mortsom_ref": "pin"}},
                     (31, "mortsom-baseline-plain"): {"r.json": summary(rev="m1", a="passed")}}
        gh = FakeGitHub(commits=commits, runs=[{"id": 31, "head_sha": "m1", "html_url": "u31"}], artifacts=artifacts,
                        run_jobs={31: [{"name": "plain / mobile-v2 on Linux (main)", "conclusion": "success"}]})
        ref, history, base = rv.baselines(gh, "m0", SETTINGS)
        self.assertEqual(base["url"], "u31")

    def test_baselines_of_another_mortsom_are_not_candidates(self):
        ref, history, base = rv.baselines(self.gh(meta_ref="old"), "m0", SETTINGS)
        self.assertEqual((ref, history, base), (None, [], {}))


class TestApply(unittest.TestCase):
    def test_swaps_verdict_labels_and_keeps_one_comment(self):
        mine = {"id": 5, "user": {"login": "github-actions[bot]"}, "body": verdict.MARKER + "\nold"}
        gh = FakeGitHub(comments=[mine])
        rv.apply(gh, 9, ("mortsom:pass", "mortsom:run"), verdict.Verdict("regression"), verdict.MARKER + "\nnew")
        methods = [(m, p.rsplit("/", 1)[-1]) for m, p, _ in gh.calls]
        self.assertIn(("DELETE", "mortsom%3Apass"), methods)
        self.assertIn(("DELETE", "mortsom%3Arun"), methods)
        self.assertIn(("POST", "labels"), methods)
        self.assertIn(("PATCH", "5"), methods)

    def test_not_applicable_removes_labels_and_the_comment_and_posts_nothing(self):
        mine = {"id": 5, "user": {"login": "github-actions[bot]"}, "body": verdict.MARKER + "\nold"}
        other_bot = {"id": 6, "user": {"login": "github-actions[bot]"}, "body": "<!-- quality-size -->\nsize"}
        other_user = {"id": 7, "user": {"login": "someone"}, "body": verdict.MARKER + "\nquoted"}
        gh = FakeGitHub(comments=[mine, other_bot, other_user])
        rv.apply(gh, 9, ("mortsom:regression",), verdict.Verdict("not-applicable"), verdict.MARKER)
        self.assertEqual([c for c in gh.calls if c[0] == "POST"], [])
        deleted = [c[1] for c in gh.calls if c[0] == "DELETE" and "/comments/" in c[1]]
        self.assertEqual(deleted, ["/repos/MostroP2P/app/issues/comments/5"])
        self.assertIn(("DELETE", "/repos/MostroP2P/app/issues/comments/5", None), gh.calls)
        self.assertIn(("DELETE", "/repos/MostroP2P/app/issues/9/labels/mortsom%3Aregression", None), gh.calls)



class TestCommentCleanup(unittest.TestCase):
    def test_a_comment_already_deleted_is_not_an_error(self):
        import urllib.error

        class GH(FakeGitHub):
            def request(self, method, path, body=None, params=None):
                if method == "DELETE" and "/comments/" in path:
                    raise urllib.error.HTTPError(path, 404, "gone", {}, None)
                return super().request(method, path, body, params)

        mine = {"id": 5, "user": {"login": "github-actions[bot]"}, "body": verdict.MARKER}
        rv.apply(GH(comments=[mine]), 9, (), verdict.Verdict("not-applicable"), verdict.MARKER)


def _zip_of(files):
    import io
    import json
    import zipfile

    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w") as z:
        for name, doc in files.items():
            z.writestr(name, json.dumps(doc))
    return buf.getvalue()


def _serve(handler):
    import http.server
    import threading

    server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), handler)
    threading.Thread(target=server.serve_forever, daemon=True).start()
    return server


class TestArtifactDownload(unittest.TestCase):
    """The artifact API answers with a redirect to signed blob storage, which
    refuses a request that also carries the GitHub token (HTTP 401)."""

    def setUp(self):
        import http.server

        archive = _zip_of({"summary.json": summary(a="passed")})
        seen = self.seen = []

        class Storage(http.server.BaseHTTPRequestHandler):
            def do_GET(self):
                seen.append(self.headers.get("Authorization"))
                if self.headers.get("Authorization"):
                    self.send_response(401)
                    self.end_headers()
                    return
                self.send_response(200)
                self.send_header("Content-Length", str(len(archive)))
                self.end_headers()
                self.wfile.write(archive)

            def log_message(self, *args):
                pass

        self.storage = _serve(Storage)
        blob = f"http://127.0.0.1:{self.storage.server_port}/blob?sig=signed"

        class Api(http.server.BaseHTTPRequestHandler):
            def do_GET(self):
                self.send_response(302)
                self.send_header("Location", blob)
                self.end_headers()

            def log_message(self, *args):
                pass

        self.api = _serve(Api)
        self.url = f"http://127.0.0.1:{self.api.server_port}/zip"

    def tearDown(self):
        for server in (self.api, self.storage):
            server.shutdown()
            server.server_close()

    def test_the_token_is_not_sent_to_the_storage_the_api_redirects_to(self):
        gh = rv.GitHub("MostroP2P/app", "secret-token")

        docs = gh.artifact_json({"name": "mortsom-pr-plain", "archive_download_url": self.url})

        self.assertEqual(self.seen, [None])
        self.assertEqual(docs, {"summary.json": summary(a="passed")})


class TestMain(unittest.TestCase):
    def run_main(self, conclusion, labels):
        import json, os, tempfile
        calls = []

        class GH(FakeGitHub):
            def __init__(self, *a, **k):
                super().__init__()

            def request(self, method, path, body=None, params=None):
                calls.append((method, path))
                if path.endswith("/pulls/7"):
                    return {"number": 7, "state": "open", "head": {"sha": "h"},
                            "labels": [{"name": n} for n in labels]}
                return []

        event = {"workflow_run": {"id": 1, "head_sha": "h", "conclusion": conclusion,
                                  "pull_requests": [{"number": 7}], "html_url": "u"}}
        with tempfile.NamedTemporaryFile("w", suffix=".json", delete=False) as f:
            json.dump(event, f)
        env = {"GITHUB_EVENT_PATH": f.name, "GITHUB_REPOSITORY": "MostroP2P/app", "GITHUB_TOKEN": "t"}
        old_gh, old_eval, old_apply = rv.GitHub, rv.evaluate, rv.apply
        applied = []
        rv.GitHub = GH
        rv.evaluate = lambda gh, run, pull: ({"mode": "subset"}, verdict.Verdict("not-applicable", "mortsom:skip"), {})
        rv.apply = lambda gh, n, labels, v, body: applied.append(v.verdict)
        try:
            os.environ.update(env)
            rv.main()
        finally:
            rv.GitHub, rv.evaluate, rv.apply = old_gh, old_eval, old_apply
            for k in env:
                os.environ.pop(k, None)
            os.unlink(f.name)
        return applied

    def test_a_skipped_run_leaves_the_verdict_alone(self):
        self.assertEqual(self.run_main("skipped", ["mortsom:pass"]), [])

    def test_a_skipped_run_with_mortsom_skip_clears_the_verdict(self):
        self.assertEqual(self.run_main("skipped", ["mortsom:skip", "mortsom:regression"]), ["not-applicable"])


if __name__ == "__main__":
    unittest.main()
