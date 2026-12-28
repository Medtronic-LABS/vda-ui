# Prescription review screen (Sehat Saathi rx module)

Staff screen for reviewing prescription photos: review, Patients, Staff and Log tabs. Opened at `/rx/review.html`.
It is a plain HTML page (not part of the React app yet) that calls the backend API of the prescription module
(`/api/v1/rx/...` in Medtronic-LABS/vda-health-backend, `backend-fastapi/app/modules/rx/`). It has its own sign-in
(staff accounts of the module, token in the `X-Rx-Auth` header), separate from this portal's login.

| File | What it is |
|---|---|
| `review.html` | the screen; a copy of `backend-fastapi/app/modules/rx/static/review.html` with one line added: it loads `config.js` from this folder |
| `config.js` | the backend address: `window.RX_CONFIG = { apiBase: "https://vda-api.mdtlabs.org/api/v1/rx" }` |

Patients use the app (they sign up with their mobile number and an MPIN; APIs `/api/v1/rx/patient/...`); this screen
only lists them (Patients tab: reset a forgotten MPIN, turn an account off).

**Deploying:** this repo's image copies the committed `dist/` (see `Dockerfile`), so the same files are also in
`dist/rx/` (what `vite build` copies from `public/`). No CI/CD yet: after a change, copy `public/rx/` to `dist/rx/`
(or run `npm run build`) and commit both.

**Two copies for now:** until this site is deployed with these files, the backend also serves the screen at
`/api/v1/rx/review`. Make every change in both copies (the only intended difference is the `config.js` line above),
or port the screen to React under `src/rx/` and then remove the backend copy. Plan:
`docs/analysis/notes/2026-12-28-rx-screens-into-vda-ui.md` in the project's working directory.
