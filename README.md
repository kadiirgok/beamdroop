# Beamdroop

Send files directly from one device to another, without uploading them to a cloud drive and without running your own server.

Beamdroop is a Flutter app. Two devices connect peer-to-peer over **WebRTC** (via `peerdart`); public STUN servers handle NAT traversal, and the file goes straight from sender to receiver.

## Features
- **Direct peer-to-peer transfer** over a WebRTC data channel; connect with a short connection ID
- **Chunked transfer** with a progress indicator, so large files are sent piece by piece
- **SHA-256 verification**: the received file is checked against the sender's hash
- **Inbox and transfer history** stored locally (Hive)
- Save to gallery / open / share received files

## Tech stack
- Flutter (Dart 3)
- State management: Riverpod (`riverpod_generator`)
- Models: `freezed` + `json_serializable`
- P2P: `peerdart` (WebRTC), Google public STUN servers
- Storage: Hive, `path_provider`
- Files: `file_picker`, `gal`, `open_filex`, `share_plus`, `crypto` (SHA-256)

## Project structure
```
lib/
  models/      connection, file metadata, transfer state (freezed)
  providers/   peer, transfer, history and UI providers (Riverpod)
  services/    peer_service (WebRTC), file_transfer_service (chunking + SHA-256), history
  screens/     home, beam (send), inbox, history
  widgets/     send/receive tabs, connection ID display, progress indicator
```

## Run locally
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Author
Abdulkadir Gök · [GitHub](https://github.com/kadiirgok) · [LinkedIn](https://www.linkedin.com/in/abdulkadirgok)
