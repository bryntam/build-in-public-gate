# XLock

XLock is a local macOS MVP for people who build with Codex and post on X.

X unlocks only while Codex works. When Codex is done, X is locked with an overlay without closing the tab, so drafts stay in place.

## What You Need

- macOS 14+
- Node.js 20+
- Codex Desktop or Codex CLI
- Arc, Chrome, or another Chromium browser that supports unpacked extensions

## Install

1. Download `XLock-0.1.0-macos.zip` from the GitHub release.
2. Unzip it.
3. Move `XLock.app` to `/Applications`.
4. Open `XLock.app`.

If macOS warns that the app is from an unidentified developer, right-click `XLock.app`, choose **Open**, then confirm. This MVP is not notarized yet.

XLock appears in the macOS menu bar. It does not show a Dock icon.

Note: XLock currently requires Node.js 20+ to be installed on your Mac.

## Browser Extension

XLock needs its local browser extension to block X.

1. Click the XLock menu bar item.
2. Choose **Open Extension Folder**.
3. Open `arc://extensions` or `chrome://extensions`.
4. Turn on **Developer mode**.
5. Choose **Load unpacked**.
6. Select the `extension` folder that XLock opened.
7. Open or refresh `https://x.com`.

Run **Run Health Check** from the XLock menu. The extension should show as connected after X is open.

## Codex Setup

XLock also needs Codex hooks so it knows when Codex starts and stops working.

1. Click the XLock menu bar item.
2. Choose **Install/Repair Codex Hooks**.
3. If Codex asks you to trust hooks, open `/hooks` in Codex and trust the XLock hook.
4. Choose **Run Health Check**.

By default, XLock hooks respond to Codex activity from any workspace. Advanced users can scope hooks to one project by running `BIPG_WORKSPACE=/path/to/project npm run hook-install` from a source checkout.

## How It Works

- **Unlocked** means XLock leaves X alone.
- **Locked + Codex idle** means X is blocked.
- **Locked + Codex working** means X is available while Codex is building.

Use **Lock XLock** when you want to build with Codex and post on X at the same time. Use **Unlock XLock** when you want normal browsing.

## Security and Permissions

XLock is local-first. It runs a Node service on `127.0.0.1:47831`, stores local runtime files in `~/Library/Application Support/XLock`, and talks to the browser extension over localhost.

The local control API uses a per-install token for actions that change state or focus apps. `GET /status` and extension heartbeat are intentionally lightweight local endpoints.

The browser extension requests access to:

- `https://x.com/*`
- `https://twitter.com/*`
- `http://localhost:47831/*`

Codex hooks are installed into `~/.codex/hooks.json`. XLock preserves existing hooks, removes older XLock hook entries, writes the updated file, and creates a timestamped backup before changing an existing hooks file.

## Uninstall

1. Quit XLock from the menu bar.
2. Remove the unpacked XLock extension from `arc://extensions` or `chrome://extensions`.
3. Remove XLock hook entries from `~/.codex/hooks.json`, or restore the latest `~/.codex/hooks.json.xlock-backup-*` file.
4. Delete `XLock.app` from `/Applications`.
5. Delete `~/Library/Application Support/XLock` if you want to remove local XLock state and logs.

## Build From Source

Clone the repo, then run:

```sh
npm run package-release
```

The installable zip is written to:

```text
dist/releases/
```

For local development:

```sh
npm run menu-bar
npm run package-app
```

`npm run package-app` writes `dist/XLock.app`. `npm run package-release` creates `dist/releases/XLock-0.1.0-macos.zip`, writes a SHA-256 checksum, and refuses to overwrite an existing release artifact.

## Local Architecture

- Native macOS menu bar app
- Local Node service on `http://localhost:47831`
- Chromium extension for Arc/Chrome
- Codex hook integration
- Codex session-file watcher fallback

## Useful Commands

```sh
npm run launch
npm run lock
npm run unlock
npm run proof
npm run completion
```

`proof` verifies the local lock/unlock flow. `completion` checks whether the app, extension, hooks, and watcher are connected.

## Troubleshooting

If X stays usable while XLock is locked, reload the extension in `arc://extensions` or `chrome://extensions`, then hard refresh X with `Cmd+Shift+R`.

If **Run Health Check** says the extension heartbeat is old, open X in the browser where the extension is installed.

If Codex does not unlock X while working, run **Install/Repair Codex Hooks** again and trust the hook in Codex if prompted.

## Privacy

This app runs locally. It watches local Codex session files to detect turn start/end events and talks to a local browser extension over `localhost`. It does not send data to a server.

Runtime state, logs, and the local API token are stored in `~/Library/Application Support/XLock`.

## Roadmap

- Code signing and notarization
- Chrome Web Store packaging
- Auto-update support
- Browser extension publishing
- Cleaner onboarding for Arc and Chrome
- Project-scoped hook setup in the native app
