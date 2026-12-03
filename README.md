# TradingView for Windows

[![Release](https://img.shields.io/github/v/release/taylorivanoff/tradingview-windows)](https://github.com/taylorivanoff/tradingview-windows/releases)
[![Downloads](https://img.shields.io/github/downloads/taylorivanoff/tradingview-windows/total)](https://github.com/taylorivanoff/tradingview-windows/releases)
[![License](https://img.shields.io/github/license/taylorivanoff/tradingview-windows)](LICENSE)

TradingView desktop app for Windows. Loads [TradingView](https://www.tradingview.com/chart/) in a native Tauri / WebView2 shell.

## Features

- **Native desktop shell** - TradingView charts in a dedicated Windows app
- **System tray** - close hides to tray; left-click toggles the window
- **Cookie persistence** - stay signed in across restarts
- **Start with Windows** - installer registers a login item
- **Download handling** - file downloads are saved to your Downloads folder with notifications

## Installation

1. Download the latest installer from [Releases](https://github.com/taylorivanoff/tradingview-windows/releases)
2. Run the installer (WebView2 Runtime is used if already installed; otherwise the bootstrapper downloads it)
3. Sign in to your TradingView account

## Security & authentication

This app is **not affiliated with TradingView**. It is an unofficial desktop wrapper around the TradingView web UI.

- You sign in on TradingView's own pages inside the WebView2 window
- Your password is never collected by this app
- Session cookies for TradingView domains are stored under this app's `%APPDATA%` folder only

## Development

Requires Rust (MSVC), WebView2, and Bun/Node. The sibling crate [`tauri-tray-base`](../tauri-tray-base) must be available at `../../tauri-tray-base` relative to this repo.

```bash
npm install
npm run icon          # regenerate icons from icon.png
npm run dev
```

### Release build

```bash
npm run release
```

Installer output: `src-tauri/target/release/bundle/nsis/`

## License

[MIT](LICENSE)
