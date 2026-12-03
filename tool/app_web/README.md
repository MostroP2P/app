# app-web: serving app.mostro.network

The web app moves from `https://mostro.network/app/` to its own origin,
`https://app.mostro.network/` (#958). Every repository of the organization
publishes on `mostro.network`, so they all share one origin, and the web
app's storage with it. During the move both addresses serve the same app.

GitHub Pages gives a repository one site and one custom domain. Once this
repository took `app.mostro.network`, `mostro.network/app/` would redirect to it.
So a second repository, `MostroP2P/app-web`, serves the new address. It holds no
app code, only `deploy-pages.yml` from this folder.

## How a deploy flows

1. A merge to `main` here runs `deploy-pages.yml`. It builds with
   `web-build.yml` and publishes `mostro.network/app/`.
2. Its `dispatch-app-web` job then sends `repository_dispatch` (`app-deployed`,
   with the commit) to app-web.
3. app-web's workflow checks the commit is a full SHA. It calls the same
   `web-build.yml` with `repository: MostroP2P/app`, that commit and
   `base-href: /`, then publishes `app.mostro.network`.

The build is defined only in `web-build.yml`, and both sites ship the same
commit. The pull-request CI smoke-tests a copy of the bundle at `/` as
well (`Smoke test the bundle at the origin root`), so a change that breaks the
root build fails before it lands.

## Setting it up (once, by an organization admin)

- [ ] Verify `mostro.network` for the organization (Settings → Pages →
      Verified domains). Otherwise anyone can claim a `*.mostro.network` Pages
      site that points at GitHub without one.
- [ ] DNS: `app.mostro.network CNAME mostrop2p.github.io.`
- [ ] Create `MostroP2P/app-web` (public) with `.github/workflows/deploy-pages.yml`
      copied from this folder.
- [ ] In app-web: Settings → Pages → Source "GitHub Actions", custom domain
      `app.mostro.network`, Enforce HTTPS.
- [ ] In app-web: the repository variables the build reads, as here:
      `FCM_VAPID_KEY` and `PUSH_WEB_ENABLED`. Called from app-web, `web-build.yml`
      sees app-web's variables, not this repository's.
- [ ] Here: a fine-grained token with Contents read and write on app-web alone,
      as the secret `APP_WEB_DISPATCH_TOKEN`. The dispatches endpoint needs that
      permission. Then set the repository variable `APP_WEB_REPOSITORY` to
      `MostroP2P/app-web`. Until the variable is set the dispatch job is skipped.
- [ ] Deploy once by hand: app-web → Actions → "Deploy app.mostro.network" → Run
      workflow, with the commit `main` is on.
- [ ] Check what has not been verified from here:
  - that Firebase web push works from the new origin (the API key's allowed
    referrers, if it has any);
  - that `mostro.network/app/` stays as it is once app-web has the custom domain.

## When this changes

`deploy-pages.yml` in app-web is a copy. When this one changes, copy it
again. `pages_bundle_test.dart` checks this copy against `web-build.yml` and
`deploy-pages.yml`, but it cannot see the one app-web runs.
