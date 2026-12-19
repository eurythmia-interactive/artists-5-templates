#!/bin/bash
# Quick Deploy Script for Cloudflare Pages
# ─────────────────────────────────────────────────────────

echo "╔══════════════════════════════════════════════════════════════════════════════╗"
echo "║                   Cloudflare Pages Deployment Script                         ║"
echo "╚══════════════════════════════════════════════════════════════════════════════╝"
echo ""

# Check if wrangler is installed
if ! command -v wrangler &> /dev/null; then
    echo "❌ Wrangler CLI not found. Installing..."
    npm install -g wrangler
fi

# Check authentication
echo "🔐 Checking Cloudflare authentication..."
if ! wrangler whoami &> /dev/null; then
    echo ""
    echo "⚠️  You need to authenticate Wrangler CLI."
    echo ""
    echo "Choose one of these options:"
    echo ""
    echo "Option 1: Interactive login (opens browser)"
    echo "  $ wrangler login"
    echo ""
    echo "Option 2: API Token (for CI/CD)"
    echo "  1. Go to: https://dash.cloudflare.com/profile/api-tokens"
    echo "  2. Create token with 'Edit Cloudflare Workers' template"
    echo "  3. Set environment variables:"
    echo "     $ export CLOUDFLARE_API_TOKEN='your-token-here'"
    echo "     $ export CLOUDFLARE_ACCOUNT_ID='your-account-id'"
    echo ""
    exit 1
fi

echo "✅ Authenticated!"
echo ""

# Build the project
echo "🔨 Building project..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ Build failed!"
    exit 1
fi

echo "✅ Build complete!"
echo ""

# Deploy to Cloudflare Pages
echo "🚀 Deploying to Cloudflare Pages..."
wrangler pages deploy dist --project-name=artists-5-templates

if [ $? -eq 0 ]; then
    echo ""
    echo "╔══════════════════════════════════════════════════════════════════════════════╗"
    echo "║                         ✅ DEPLOYMENT SUCCESSFUL!                            ║"
    echo "╚══════════════════════════════════════════════════════════════════════════════╝"
    echo ""
    echo "🌐 Your site is live at:"
    echo "   https://artists-5-templates.pages.dev"
    echo ""
    echo "📊 View deployment details:"
    echo "   https://dash.cloudflare.com → Workers & Pages → artists-5-templates"
    echo ""
else
    echo ""
    echo "❌ Deployment failed!"
    echo ""
    echo "Troubleshooting:"
    echo "  - Check if project exists: wrangler pages project list"
    echo "  - Create project first: wrangler pages project create artists-5-templates"
    echo "  - Check Cloudflare dashboard for errors"
    exit 1
fi
