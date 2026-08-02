#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CONVERTER="$REPO_DIR/convert.py"
INSTALL_DIR="$HOME/Applications"
APP_PATH="$INSTALL_DIR/JPG to WEBP.app"
RESOURCE_DIR="$APP_PATH/Contents/Resources"
TEMP_SCRIPT="$(mktemp -t jpg-to-webp)"

cleanup() {
    rm -f "$TEMP_SCRIPT"
}
trap cleanup EXIT

if ! command -v python3 >/dev/null 2>&1; then
    /usr/bin/osascript -e 'display alert "Python 3 is required" message "Install Python 3 from python.org and run this installer again." as critical'
    exit 1
fi

if [ ! -f "$CONVERTER" ]; then
    /usr/bin/osascript -e 'display alert "convert.py was not found" message "Keep the macos folder next to convert.py and run the installer again." as critical'
    exit 1
fi

cat > "$TEMP_SCRIPT" <<'APPLESCRIPT'
property appName : "JPG to WEBP"

on run
    display dialog "Drag one or more JPG or JPEG files onto this application icon." with title appName buttons {"OK"} default button "OK"
end run

on open droppedItems
    set applicationPath to POSIX path of (path to me)
    set pythonPath to applicationPath & "Contents/Resources/venv/bin/python3"
    set converterPath to applicationPath & "Contents/Resources/convert.py"
    set commandText to quoted form of pythonPath & space & quoted form of converterPath

    repeat with droppedItem in droppedItems
        set commandText to commandText & space & quoted form of POSIX path of droppedItem
    end repeat

    try
        set resultText to do shell script commandText
        display dialog resultText with title appName buttons {"OK"} default button "OK"
    on error errorMessage
        display alert "Conversion failed" message errorMessage as critical
    end try
end open
APPLESCRIPT

mkdir -p "$INSTALL_DIR"
rm -rf "$APP_PATH"

printf 'Creating JPG to WEBP.app...\n'
/usr/bin/osacompile -o "$APP_PATH" "$TEMP_SCRIPT"
mkdir -p "$RESOURCE_DIR"
cp "$CONVERTER" "$RESOURCE_DIR/convert.py"

printf 'Installing Pillow inside the application...\n'
python3 -m venv "$RESOURCE_DIR/venv"
"$RESOURCE_DIR/venv/bin/python3" -m pip install Pillow

/usr/bin/codesign --force --deep --sign - "$APP_PATH" >/dev/null 2>&1 || true

/usr/bin/osascript -e 'display dialog "JPG to WEBP was installed in your Applications folder. Drag JPG or JPEG files onto the app icon." with title "Installation completed" buttons {"Show App"} default button "Show App"'
open -R "$APP_PATH"
