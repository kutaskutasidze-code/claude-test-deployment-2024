#!/bin/bash
# Permanent Vercel Deployment Script
# Created by Claude for autonomous deployments

set -e

echo "🚀 Starting deployment..."

# Check if VERCEL_TOKEN is set
if [ -z "$VERCEL_TOKEN" ]; then
    echo "❌ Error: VERCEL_TOKEN not set"
    echo "Please run: export VERCEL_TOKEN='your_token_here'"
    exit 1
fi

# Deploy using Vercel API
echo "📦 Deploying to Vercel..."
npx vercel --token="$VERCEL_TOKEN" --prod --yes

echo "✅ Deployment complete!"
