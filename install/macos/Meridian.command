#!/bin/bash
set -eu
URL="${1:-}"
if [ -z "$URL" ]; then
  URL=$(osascript -e 'text returned of (display dialog "Paste the published Meridian link" default answer "https://")')
fi
case "$URL" in
  http://*|https://*) ;;
  *) echo "Need an http or https link." >&2; exit 1 ;;
esac
case "$URL" in
  *[\'"\`\$\\]*) echo "That link has characters this installer will not write." >&2; exit 1 ;;
esac
APP="$HOME/Applications/Meridian.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cat > "$APP/Contents/Info.plist" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>Meridian</string>
  <key>CFBundleIdentifier</key><string>com.meridian.atlas</string>
  <key>CFBundleVersion</key><string>1.0.0</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleExecutable</key><string>Meridian</string>
</dict></plist>
EOF
printf '%s\n' '#!/bin/bash' "open $(printf %q "$URL")" > "$APP/Contents/MacOS/Meridian"
chmod +x "$APP/Contents/MacOS/Meridian"
open "$APP"
echo "Meridian.app is in Applications."
