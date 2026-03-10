# iOS and Web Development Setup

Development workspace for building iOS apps (Swift/SwiftUI) and websites (Next.js).

## Quick Start

### 1. Run the setup script (first time only)

```bash
cd /Users/junhuichoi/Desktop/Setting
./setup.sh
```

This installs Homebrew, Node.js, CocoaPods, and web dependencies. You may be prompted for your password.

**Manual install** (if the script fails):

```bash
# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Node.js
brew install node

# Xcode Command Line Tools (if prompted)
xcode-select --install
sudo xcodebuild -license accept

# CocoaPods
brew install cocoapods

# Web dependencies
cd web && npm install && cd ..
```

### 2. Web (Next.js)

```bash
cd web
npm install   # if not already run by setup.sh
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

### 3. iOS (Xcode)

1. Install **Xcode** from the Mac App Store
2. Open Xcode → File → New → Project → iOS App (SwiftUI)
3. Save the project into the `ios/` folder
4. Build and run in the Simulator (⌘R)

See [ios/README.md](ios/README.md) for details.

## Structure

```
Setting/
├── web/          Next.js app (TypeScript, Tailwind)
├── ios/          Swift/SwiftUI Xcode project
├── setup.sh      Environment setup script
├── .gitignore
└── README.md     This file
```

## Verification

- `brew --version`
- `node -v` and `npm -v`
- `pod --version`
- Web: `cd web && npm run dev`
- iOS: Build and run in Xcode Simulator
