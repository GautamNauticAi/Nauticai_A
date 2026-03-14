# NautiCAI — Deploy and run

Production: **Backend on Google Cloud Run**, **Frontend on Vercel or Netlify**. See **[PRODUCTION_DEPLOY.md](PRODUCTION_DEPLOY.md)** for the full guide.

---

## Run locally (development)

**Terminal 1 — Backend**
```powershell
cd underwater-maritime-infra
python -m venv venv
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn backend.main:app --host 0.0.0.0 --port 8000
```

**Terminal 2 — Frontend**
```powershell
cd underwater-maritime-infra\frontend
npm install
npm start
```
Open **http://localhost:3000**. The frontend uses `proxy` in `package.json` to talk to the backend on port 8000.

**Optional:** Serve the marketing site (website/) on port 8080: `cd website && python -m http.server 8080`.

---

## Deploy to Google Cloud (backend)

From project root (PowerShell):
```powershell
.\deploy-gcp.ps1 -ProjectId YOUR_PROJECT_ID
```
Details: [DEPLOY-GCP.md](DEPLOY-GCP.md). From GitHub: [DEPLOY-GCP-GITHUB.md](DEPLOY-GCP-GITHUB.md).

---

## Deploy frontend (Vercel / Netlify)

See [PRODUCTION_DEPLOY.md](PRODUCTION_DEPLOY.md) for backend (GCP) + frontend (Vercel or Netlify) with env vars and CORS.

---

## Summary

| Goal           | Action                    | URL / command |
|----------------|---------------------------|----------------|
| Local backend  | `uvicorn backend.main:app --port 8000` | http://localhost:8000 |
| Local frontend | `cd frontend && npm start` | http://localhost:3000 |
| Production     | [PRODUCTION_DEPLOY.md](PRODUCTION_DEPLOY.md) | GCP + Vercel/Netlify |
