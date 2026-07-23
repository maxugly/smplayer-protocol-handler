#!/bin/bash
set -e

echo "Installing SMPlayer protocol handler..."

mkdir -p ~/.local/bin ~/.local/share/applications

# Install handler script
install -m 755 smplayer-handler ~/.local/bin/smplayer-handler

# Install desktop file
cp smplayer-handler.desktop ~/.local/share/applications/

# Register protocol
xdg-mime default smplayer-handler.desktop x-scheme-handler/smplayer
update-desktop-database ~/.local/share/applications

echo "✅ Installation complete!"
echo "Test with: smplayer-handler 'smplayer://https://www.youtube.com/watch?v=dQw4w9wgxcq'"
