#!/bin/bash
# NautiCAI — Deploy backend to Google Cloud Run
# Frontend: deploy separately to Vercel/Netlify (see PRODUCTION_DEPLOY.md)
# Prerequisites: gcloud auth login, gcloud config set project YOUR_PROJECT_ID

set -e

PROJECT_ID=$(gcloud config get-value project)
REGION="${GCP_REGION:-us-central1}"
BACKEND_SERVICE="nauticai-api"
BACKEND_IMAGE="gcr.io/${PROJECT_ID}/${BACKEND_SERVICE}"

echo "  NautiCAI — Deploying backend to Cloud Run (${REGION})"

gcloud services enable run.googleapis.com containerregistry.googleapis.com cloudbuild.googleapis.com --quiet

echo "[1/3] Building backend image..."
gcloud builds submit --tag "${BACKEND_IMAGE}" --timeout=1200 -f Dockerfile .

echo "[2/3] Deploying to Cloud Run..."
gcloud run deploy "${BACKEND_SERVICE}" \
  --image "${BACKEND_IMAGE}" \
  --region "${REGION}" \
  --platform managed \
  --allow-unauthenticated \
  --memory 4Gi \
  --cpu 2 \
  --timeout 120 \
  --max-instances 5 \
  --port 8080

BACKEND_URL=$(gcloud run services describe "${BACKEND_SERVICE}" --region "${REGION}" --format="value(status.url)")
echo ""
echo "  Backend URL: ${BACKEND_URL}"
echo "  API docs:    ${BACKEND_URL}/docs"
echo "  Set REACT_APP_API_URL to this URL when deploying frontend (Vercel/Netlify)."
