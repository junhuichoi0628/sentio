# iOS Project

Create a new SwiftUI app in Xcode:

1. Open **Xcode**
2. File → New → Project
3. Choose **iOS** → **App**
4. Set Product Name, choose **SwiftUI** for Interface and **Swift** for Language
5. Save the project in this `ios/` directory (as the parent folder)
6. Build and run in the iOS Simulator (⌘R)

Or create a new project from the command line after Xcode is set up:

```bash
# After creating the project in Xcode, build from CLI:
cd ios
xcodebuild -scheme YourAppName -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 16'
```
