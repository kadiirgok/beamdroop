# Desktop Platform Setup Guide

BeamDrop now supports Desktop platforms (Windows, macOS, Linux) in addition to Mobile!

## Platform-Specific Requirements

### 🪟 Windows
No additional setup required! Just run:
```bash
flutter run -d windows
```

### 🍎 macOS
**Important:** You must configure entitlements for network and file access.

#### Update `macos/Runner/DebugProfile.entitlements`:
```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <!-- Network access for WebRTC P2P -->
    <key>com.apple.security.network.client</key>
    <true/>
    <key>com.apple.security.network.server</key>
    <true/>

    <!-- File system access for Downloads -->
    <key>com.apple.security.files.downloads.read-write</key>
    <true/>
    <key>com.apple.security.files.user-selected.read-write</key>
    <true/>

    <!-- Disable App Sandbox for development -->
    <key>com.apple.security.app-sandbox</key>
    <true/>
</dict>
</plist>
```

#### Update `macos/Runner/Release.entitlements`:
Same as `DebugProfile.entitlements`.

Then run:
```bash
flutter run -d macos
```

### 🐧 Linux
No additional setup required! Just run:
```bash
flutter run -d linux
```

## File Saving Behavior

### Mobile (Android/iOS)
- Received files are saved to **Photo Gallery/Videos**
- Location: `Gallery/Movies/BeamDrop/`
- Uses `saver_gallery` plugin

### Desktop (Windows/macOS/Linux)
- Received files are saved to **Downloads folder**
- Location: `~/Downloads/BeamDrop/`
- Files are timestamped: `video_1234567890.mp4`
- No gallery integration (desktop doesn't have a "gallery")

## UI Responsiveness

The UI automatically adapts:

- **Mobile (< 600px width):** Full-width layout
- **Desktop (> 600px width):** Centered with 500px max-width

## Window Management (Desktop Only)

- Default window size: **800x600**
- Minimum window size: **400x600** (prevents UI breakage)
- Window title: **"BeamDrop - P2P Transfer"**
- Window is centered on launch

## Testing Multi-Platform

### Test Desktop ↔ Desktop
```bash
# Terminal 1 - Windows
flutter run -d windows

# Terminal 2 - macOS (on Mac)
flutter run -d macos
```

### Test Desktop ↔ Mobile
```bash
# Terminal 1 - Desktop
flutter run -d windows

# Terminal 2 - Android
flutter run -d <android-device-id>
```

The P2P connection works across ALL platforms! 🚀

## Known Limitations

1. **macOS Sandbox:** If you encounter permission issues, disable App Sandbox in entitlements
2. **Linux File Picker:** May require additional GTK dependencies
3. **Web:** Not supported (WebRTC data channels have limitations in browsers)

## Troubleshooting

### macOS: "Network access denied"
→ Check `com.apple.security.network.client` entitlement

### macOS: "Can't save to Downloads"
→ Check `com.apple.security.files.downloads.read-write` entitlement

### Windows: "Missing DLLs"
→ Run `flutter doctor` and ensure Windows development is set up

### Linux: File picker doesn't open
→ Install GTK dependencies:
```bash
sudo apt-get install libgtk-3-dev
```

## Production Builds

### Windows
```bash
flutter build windows --release
```

### macOS (requires Apple Developer Certificate)
```bash
flutter build macos --release
```

### Linux
```bash
flutter build linux --release
```

---

**Enjoy cross-platform P2P file transfers with BeamDrop! 🎉**
