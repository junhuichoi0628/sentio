#!/bin/bash
# iOS and Web Development Environment Setup Script
# Run this script in your terminal: ./setup.sh
# You will be prompted for your password when installing Homebrew and CocoaPods

set -e

echo "=== iOS and Web Dev Setup ==="

# 1. Install Homebrew (if missing)
if ! command -v brew &>/dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    # Add Homebrew to PATH for Apple Silicon
    [[ -f /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
    [[ -f /usr/local/bin/brew ]] && eval "$(/usr/local/bin/brew shellenv)"
else
    echo "Homebrew already installed."
fi

# 2. Install Node.js
if ! command -v node &>/dev/null; then
    echo "Installing Node.js..."
    brew install node
else
    echo "Node.js already installed: $(node -v)"
fi

# 3. Xcode Command Line Tools
if ! xcode-select -p &>/dev/null; then
    echo "Installing Xcode Command Line Tools (a dialog will appear)..."
    xcode-select --install
else
    echo "Xcode Command Line Tools installed."
fi

# 4. Accept Xcode license (if needed)
echo "Checking Xcode license..."
sudo xcodebuild -license accept 2>/dev/null || true

# 5. Install CocoaPods
if ! command -v pod &>/dev/null; then
    echo "Installing CocoaPods..."
    brew install cocoapods
else
    echo "CocoaPods already installed: $(pod --version)"
fi

# 6. Install web dependencies
if [ -d "web" ] && [ -f "web/package.json" ]; then
    echo "Installing web dependencies..."
    cd web && npm install && cd ..
fi

echo ""
echo "=== Setup complete! ==="
echo "Verify: brew --version, node -v, pod --version"
echo "Web: cd web && npm run dev"
echo "iOS: Open ios/ in Xcode (create project first if empty)"
