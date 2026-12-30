# Swaccess

[English](README.md)

Разрешения на работу с медиа и переход в системные настройки. Требуется Swift 6 и iOS 17, macOS 14 или tvOS 17. Разрешение на распознавание речи доступно на iOS и macOS.

## Подключение

Добавьте пакет в Xcode и выберите продукт `Swaccess` либо укажите зависимость в SwiftPM.

```swift
.package(url: "https://github.com/SwanSuite/Swaccess", from: "1.0.0")
```

## Разрешения

Добавьте в `Info.plist` приложения описания для используемых разрешений.

| Возможность | Ключ описания |
| --- | --- |
| Доступ к микрофону | `NSMicrophoneUsageDescription` |
| Распознавание речи | `NSSpeechRecognitionUsageDescription` |
| Съёмка камерой | `NSCameraUsageDescription` |
| Чтение и запись через `Access.PhotoLibrary` | `NSPhotoLibraryUsageDescription` |
| Только добавление фото через `Access.PhotoLibrary` | `NSPhotoLibraryAddUsageDescription` |

Для доступа к микрофону в приложении macOS с песочницей включите **Audio Input** в App Sandbox. Типы `Access` предоставляют асинхронный запрос разрешений и метод `openSettings()`.

## Пример

```swift
import Swaccess

let granted = await Access.Capture.Video.requestAccess()
```
