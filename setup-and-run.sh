#!/bin/bash
# setup-and-run.sh — Lumina's automated dev workflow v1.0
# Usage: ./setup-and-run.sh <repo-url>

set -e

REPO_URL="$1"
APP_NAME=$(basename "$REPO_URL" .git)

ROOT_DIR="/Users/loomisgreen/$APP_NAME"
LUMINA_DIR="/Users/loomisgreen/Lumina Green AI/$APP_NAME"

# Check if already exists
echo "Checking for existing folder..."
if [ -d "$ROOT_DIR" ]; then
    echo "Found at ROOT: $ROOT_DIR"
    echo "Delete and re-clone? (y/n)"
    read -r CONFIRM
    if [ "$CONFIRM" = "y" ]; then
        rm -rf "$ROOT_DIR"
        echo "Deleted."
    else
        echo "Using existing folder."
    fi
elif [ -d "$LUMINA_DIR" ]; then
    echo "Found in Lumina folder: $LUMINA_DIR"
    echo "Delete and re-clone? (y/n)"
    read -r CONFIRM
    if [ "$CONFIRM" = "y" ]; then
      rm -rf "$LUMINA_DIR"
      echo "Deleted."
    else
      echo "Using existing folder."
    fi
fi

# Clone fresh
echo "Cloning to /Users/loomisgreen/$APP_NAME ..."
cd /Users/loomisgreen
git clone "$REPO_URL"

cd "$APP_NAME"

# Check for forbidden ports
if [ -f ".env" ]; then
    PORT=$(grep -E "(PORT|port)=" .env | head -1 | cut -d= -f2 || true)
    if [ -n "$PORT" ] && [ "$PORT" -ge 3000 ] && [ "$PORT" -le 3999 ]; then
        echo "⚠️  WARNING: Port $PORT is in forbidden range 3000-3999"
        echo "Suggested alternatives: 4040, 5050, 7000, 8000"
    fi
fi

echo ""
echo "✅ Setup complete at: /Users/loomisgreen/$APP_NAME"
echo ""
echo "Next steps:"
echo "  - cd /Users/loomisgreen/$APP_NAME"
echo "  - Install deps?"
echo "  - Start the server?"
echo "  - Or tell Lumina what you want to do!"
echo ""
echo "Remember: never use ports 3000–3999!"
