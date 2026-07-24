# XLock v0.1.0

First public MVP of XLock.

XLock is a local macOS menu bar app for people who build with Codex and post on X. When XLock is locked, X is blocked while Codex is idle and automatically becomes available while Codex is working.

## Highlights

- Native macOS menu bar app
- Local X/Twitter blocker for Arc and Chrome
- Codex hook integration
- Session watcher fallback for Codex Desktop
- Native settings window and health check
- Release zip packaging with bundled local engine and extension

## Install

1. Download `XLock-0.1.0-macos.zip`.
2. Unzip it.
3. Move `XLock.app` to `/Applications`.
4. Open `XLock.app`.
5. Use **Open Extension Folder** from the menu bar app and load that folder as an unpacked extension in Arc or Chrome.
6. Use **Install/Repair Codex Hooks** from the menu bar app.
7. Run **Run Health Check**.

The release also includes `XLock-0.1.0-macos.zip.sha256` for checksum verification.

## Known Limitations

- The app is not signed or notarized yet, so macOS may require right-clicking the app and choosing **Open** the first time.
- Node.js 20+ must be installed on the Mac.
- The browser extension is loaded manually as an unpacked extension for now.
- The app is local-only and uses a localhost service protected by a per-install token for state-changing actions.
- Runtime state, logs, and the local API token are stored in `~/Library/Application Support/XLock`.
- Codex hooks respond to Codex activity from any workspace by default in this MVP.
