# Swaccess

[Русский](README.ru.md)

Media permissions and shortcuts to system settings for Swift. Requires Swift 6, iOS 17, macOS 14, or tvOS 17. Speech authorization is available on iOS and macOS.

## Installation

Add the package in Xcode and select the `Swaccess` product, or add this dependency in SwiftPM.

```swift
.package(url: "https://github.com/SwanSuite/Swaccess", from: "1.0.0")
```

## Permissions

Add the usage descriptions for the APIs your app calls to the app target's `Info.plist`.

| Feature | Usage description key |
| --- | --- |
| Microphone access | `NSMicrophoneUsageDescription` |
| Speech recognition | `NSSpeechRecognitionUsageDescription` |
| Camera capture | `NSCameraUsageDescription` |
| Read/write access through `Access.PhotoLibrary` | `NSPhotoLibraryUsageDescription` |
| Add-only access through `Access.PhotoLibrary` | `NSPhotoLibraryAddUsageDescription` |

For a sandboxed macOS app, enable **Audio Input** in App Sandbox to use the microphone. The `Access` types expose async permission requests and `openSettings()`.

## Example

```swift
import Swaccess

let granted = await Access.Capture.Video.requestAccess()
```
