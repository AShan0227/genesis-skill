#!/bin/bash
# Genesis Setup Script for OpenClaw
# Run this on a new machine to deploy Genesis

set -e

echo "🐉 Genesis Setup"
echo "================"

# Check prerequisites
command -v node >/dev/null 2>&1 || { echo "❌ Node.js required. Install: https://nodejs.org"; exit 1; }
command -v pnpm >/dev/null 2>&1 || { echo "Installing pnpm..."; npm install -g pnpm; }

GENESIS_DIR="${GENESIS_DIR:-$HOME/Projects/genesis}"

# Clone if not exists
if [ ! -d "$GENESIS_DIR" ]; then
  echo "📥 Cloning Genesis..."
  git clone git@github.com:AShan0227/genesis.git "$GENESIS_DIR"
else
  echo "📥 Updating Genesis..."
  cd "$GENESIS_DIR" && git pull
fi

cd "$GENESIS_DIR"

# Install dependencies
echo "📦 Installing dependencies..."
pnpm install

# Build
echo "🔨 Building..."
pnpm build

# Check for API key
if [ -z "$DEEPSEEK_API_KEY" ]; then
  echo ""
  echo "⚠️  DEEPSEEK_API_KEY not set."
  echo "   Set it in your shell profile:"
  echo "   export DEEPSEEK_API_KEY=sk-your-key-here"
  echo ""
fi

# Initialize a working directory
WORK_DIR="${WORK_DIR:-$HOME/Projects/genesis-venture}"
if [ ! -d "$WORK_DIR" ]; then
  mkdir -p "$WORK_DIR"
  cd "$WORK_DIR"
  node "$GENESIS_DIR/packages/cli/dist/index.js" init --template venture-scout
  echo "✅ Initialized venture-scout template in $WORK_DIR"
fi

echo ""
echo "✅ Genesis installed!"
echo ""
echo "To start:"
echo "  cd $WORK_DIR"
echo "  export DEEPSEEK_API_KEY=sk-your-key"
echo "  genesis up --port 4201"
echo ""
echo "Web dashboard:"
echo "  cd $GENESIS_DIR/packages/web && pnpm dev"
echo "  → http://localhost:3000"
echo ""
echo "OpenClaw skill:"
echo "  Copy skills/genesis/ to your OpenClaw workspace skills/"
