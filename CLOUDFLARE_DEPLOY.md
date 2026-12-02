# Cloudflare Pages deployment

This repository is a framework-free static website. Its browser code continues to use Firebase for authentication, Firestore, Analytics, and Storage; Cloudflare Pages only serves the front-end files.

## Git-connected Pages setup

In Cloudflare, create a **Pages** project and connect the GitHub repository `Nyerho/nexgold-xchange`. Use these build settings:

- Production branch: `main`
- Framework preset: `None`
- Root directory: `/` (repository root)
- Build command: `bash scripts/build-pages.sh`
- Build output directory: `dist`

The build script stages the HTML, runtime JavaScript, stylesheet, `assest/` images, and Cloudflare `_headers`/`_redirects` files into `dist/`. Firebase configuration, Firestore rules and indexes, Git metadata, and the investment test file are not copied into the public deployment. The `wrangler.toml` file declares the Pages project name and output directory for Wrangler-based local development or deployment.

Alternatively, test the staged site locally with `bash scripts/build-pages.sh` followed by `npx wrangler pages dev ./dist`. Once a Pages project exists and Wrangler is authenticated, a manual deployment can be made with `npx wrangler pages deploy ./dist --project-name nexgold-xchange`. The Git-connected workflow is preferred for automatic deployments and branch previews.

## Firebase checks before launch

1. In Firebase Authentication settings, add the production `*.pages.dev` hostname and any custom domain used for sign-in to **Authorized domains**. Add preview hosts only if sign-in is expected to work on previews.
2. Cloudflare does not deploy Firebase Firestore rules or indexes. Keep those managed through Firebase tooling, and review the active rules and admin authorization before exposing the site publicly.
3. The Firebase browser configuration in `firebase-init.js` is client-side configuration, not a server secret. Apply appropriate API-key restrictions in Google Cloud/Firebase and rely on Firebase Authentication and Firestore/Storage rules for access control.
4. Do not treat a successful static deployment as a security review of the application or its Firebase project.

## Local checks

```sh
bash scripts/build-pages.sh
node investments.test.js
```

The generated `dist/` directory is ignored by Git and can be rebuilt at any time. The existing Firebase Hosting configuration is left intact.