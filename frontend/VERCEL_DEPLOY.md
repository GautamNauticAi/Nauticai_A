# Deploy NautiCAI frontend to Vercel

## 1. Connect the repo

- Go to [vercel.com](https://vercel.com) → **Add New** → **Project**.
- Import your Git repository (GitHub / GitLab / Bitbucket).
- **Root Directory:** click **Edit** and set to **`frontend`** (not the repo root).

## 2. Build & output (defaults)

| Setting           | Value              |
|-------------------|--------------------|
| **Framework Preset** | Create React App |
| **Build Command**   | `npm run build`  |
| **Output Directory** | `build`        |

(These are set in `vercel.json`; Vercel will use them automatically.)

## 3. Environment variable (required for production)

Add a variable so the app talks to your backend:

| Name                 | Value                          |
|----------------------|---------------------------------|
| `REACT_APP_API_URL`  | `https://YOUR_BACKEND_URL`      |

- Replace `YOUR_BACKEND_URL` with your backend URL (e.g. Cloud Run), **no trailing slash**.
- Example: `https://nauticai-api-xxxxx-uc.a.run.app`
- If you deploy the backend later, add this variable in Vercel and redeploy.

## 4. Deploy

Click **Deploy**. Vercel will run `npm run build` in the `frontend` folder and serve the `build` output.

## 5. After deploy

- Your app will be at `https://your-project.vercel.app`.
- Confirm the UI shows “API Online” (or similar) only after `REACT_APP_API_URL` points to a running backend.
