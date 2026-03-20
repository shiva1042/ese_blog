#!/bin/bash
set -e

echo "========================================="
echo "  ESE Electronics & Telecom Blog Deploy"
echo "========================================="
echo ""

# Check if firebase CLI is installed
if ! command -v firebase &> /dev/null; then
  echo "Firebase CLI not found. Installing..."
  npm install -g firebase-tools
fi

# Check if logged in
echo "[1/4] Checking Firebase login..."
if ! firebase projects:list --project ese-prep &> /dev/null; then
  echo "Not logged in. Running firebase login..."
  firebase login
fi

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
  echo "[2/4] Installing dependencies..."
  npm install
else
  echo "[2/4] Dependencies already installed."
fi

# Build
echo "[3/4] Building production bundle..."
npm run build

# Deploy
echo "[4/4] Deploying to Firebase (project: ese-prep)..."
firebase deploy --project ese-prep --only hosting

echo ""
echo "========================================="
echo "  Deploy complete!"
echo "  Site: https://ese-prep.web.app"
echo "========================================="
