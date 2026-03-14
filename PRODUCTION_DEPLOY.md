# NautiCAI — Production deployment

**Backend:** Google Cloud Run (FastAPI + ML model)  
**Frontend:** Vercel (recommended) or Netlify (React app)

---

## 1. Backend — Google Cloud Run

### Prerequisites
- [Google Cloud SDK](https://cloud.google.com/sdk/docs/install) (`gcloud`) installed
- Docker installed (for local build) or use GitHub → Cloud Run (see [DEPLOY-GCP-GITHUB.md](DEPLOY-GCP-GITHUB.md))
- `gcloud auth login` and a GCP project

### Deploy from your machine (PowerShell, project root)

```powershell
.\deploy-gcp.ps1 -ProjectId YOUR_PROJECT_ID
```

This builds the backend Docker image, pushes to Artifact Registry, and deploys to Cloud Run. Note the **Service URL** (e.g. `https://nauticai-api-xxxxx-uc.a.run.app`).

### Set environment variables (Cloud Run)

In [Cloud Run Console](https://console.cloud.google.com/run) → your service → **Edit & deploy new revision** → **Variables and secrets**:

| Name | Value |
|------|--------|
| `NAUTICAI_BASE_URL` | Your Cloud Run URL (no trailing slash), e.g. `https://nauticai-api-xxxxx-uc.a.run.app` |

Optional (WhatsApp): `TWILIO_ACCOUNT_SID`, `TWILIO_AUTH_TOKEN`, `TWILIO_WHATSAPP_FROM`. See [WHATSAPP_SETUP.md](WHATSAPP_SETUP.md).

### Verify backend

```bash
curl https://YOUR_CLOUD_RUN_URL/api/health
```
Expect JSON: `{"status":"ok", ...}`.

---

## 2. Frontend — Vercel (recommended)

1. Push your repo to GitHub (if not already).
2. Go to [vercel.com](https://vercel.com) → **Add New** → **Project** → Import your repo.
3. **Root Directory:** set to `frontend` (not the repo root).
4. **Build Command:** `npm run build` (default).
5. **Environment variables:** Add:
   - `REACT_APP_API_URL` = `https://YOUR_CLOUD_RUN_URL` (no trailing slash)
6. Deploy. Vercel gives you a URL (e.g. `https://nauticai-xxx.vercel.app`).

CORS is already set on the backend to allow any origin (`allow_origins=["*"]` in `backend/main.py`), so the Vercel domain will work.

---

## 3. Frontend — Netlify (alternative)

1. Push repo to GitHub → [netlify.com](https://netlify.com) → **Add new site** → **Import from Git**.
2. **Base directory:** `frontend`.
3. **Build command:** `npm run build`.
4. **Publish directory:** `frontend/build`.
5. **Environment variables:** Add `REACT_APP_API_URL` = your Cloud Run URL (no trailing slash).
6. Deploy.

---

## 4. Optional: Marketing website (website/)

The `website/` folder is a static landing (About, Contact, Demo gate). You can:

- Deploy to **Firebase Hosting**: `firebase init hosting` (public directory: `website`), then `firebase deploy --only hosting`. See [DEPLOY-GCP.md](DEPLOY-GCP.md) for Firebase steps.
- Or upload `website/` to **Vercel/Netlify** as a second site, or the same Netlify account with a different subdomain.

In `website/index.html` and `website/demo.html`, set:
- `data-api-url="https://YOUR_CLOUD_RUN_URL"`
- `data-app-url="https://YOUR_VERCEL_OR_NETLIFY_APP_URL"`

---

## 5. Checklist before go-live

- [ ] Backend health: `https://YOUR_BACKEND_URL/api/health` returns OK.
- [ ] Frontend env: `REACT_APP_API_URL` points to backend URL (no trailing slash).
- [ ] In the app UI, “API Online” or equivalent shows when backend is reachable.
- [ ] [DEPLOYMENT_CHECKLIST.md](DEPLOYMENT_CHECKLIST.md) for links, buttons, and production behaviour.

---

## Quick reference

| Component | Where | URL / env |
|-----------|--------|-----------|
| Backend | Google Cloud Run | `NAUTICAI_BASE_URL` = Cloud Run URL |
| React app | Vercel or Netlify | `REACT_APP_API_URL` = Cloud Run URL (set at build time) |
| Marketing site | Firebase / Vercel / Netlify | `data-api-url`, `data-app-url` in HTML |
