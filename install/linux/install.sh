#!/bin/sh
set -eu
URL="${1:-}"
if [ -z "$URL" ]; then
  printf "Paste the published Meridian link: "
  read -r URL
fi
case "$URL" in
  http://*|https://*) ;;
  *) echo "Need an http or https link." >&2; exit 1 ;;
esac
case "$URL" in
  *[\'"\`\$\\]*) echo "That link has characters this installer will not write." >&2; exit 1 ;;
esac
mkdir -p "$HOME/.local/share/applications" "$HOME/.local/share/icons"
cat > "$HOME/.local/share/applications/meridian.desktop" << EOF
[Desktop Entry]
Type=Application
Name=Meridian
Comment=World atlas
Exec=xdg-open $URL
Icon=meridian
Terminal=false
Categories=Education;Science;
EOF
cat > "$HOME/.local/share/icons/meridian.svg" << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32">
  <rect width="32" height="32" rx="7" fill="#10161c"/>
  <circle cx="16" cy="16" r="9" fill="#16324a" stroke="#f3efe6" stroke-width="1.6"/>
  <line x1="16" y1="7.6" x2="16" y2="24.4" stroke="#e2a15a" stroke-width="2.2" stroke-linecap="round"/>
  <circle cx="16" cy="16" r="1.85" fill="#e2a15a"/>
</svg>
EOF
update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true
echo "Meridian is in your application menu."
