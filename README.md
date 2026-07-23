# SMPlayer Protocol Handler

Lightweight way to open YouTube (and other) links directly in SMPlayer from the browser.

## How It Works

Registers a custom `smplayer://` URL scheme on your desktop. When a link like `smplayer://https://www.youtube.com/watch?v=dQw4w9wgxcq` is opened, the handler:

1. Strips the `smplayer://` prefix
2. URL-decodes the remaining path (handles `%3A`, `%2F`, etc.)
3. Passes the clean URL to SMPlayer

## Prerequisites

- [SMPlayer](https://www.smplayer.info/) installed and on your `PATH`
- Python 3 (for URL decoding; falls back gracefully if missing)
- A Linux desktop with XDG support

## Installation

```bash
git clone https://github.com/maxugly/smplayer-protocol-handler.git
cd smplayer-protocol-handler
./install.sh
```

## Usage

After installation, open any `smplayer://` URL in your browser or from the command line:

```bash
xdg-open 'smplayer://https://www.youtube.com/watch?v=dQw4w9wgxcq'
```

## Uninstall

```bash
rm ~/.local/bin/smplayer-handler
rm ~/.local/share/applications/smplayer-handler.desktop
update-desktop-database ~/.local/share/applications
```

## License

Public domain — do whatever you want with it.
