#!/bin/bash
# Builds Rustle.app (and optionally a .dmg) into build/.
#   ./build.sh              native architecture
#   ./build.sh --universal  Apple silicon + Intel
#   ./build.sh --dmg        also package build/Rustle.dmg
#   ./build.sh --install    copy it to /Applications (findable with Spotlight) and open it
set -euo pipefail
cd "$(dirname "$0")"

ARCHS=()
DMG=0
INSTALL=0
for arg in "$@"; do
    case "$arg" in
        --universal) ARCHS=(--arch arm64 --arch x86_64) ;;
        --dmg) DMG=1 ;;
        --install) INSTALL=1 ;;
        *) echo "unknown option: $arg" >&2; exit 1 ;;
    esac
done

swift build -c release ${ARCHS[@]+"${ARCHS[@]}"}
BIN="$(swift build -c release ${ARCHS[@]+"${ARCHS[@]}"} --show-bin-path)/Rustle"

APP=build/Rustle.app
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN" "$APP/Contents/MacOS/Rustle"
cp Resources/Info.plist "$APP/Contents/Info.plist"
if [[ -f Resources/AppIcon.icns ]]; then cp Resources/AppIcon.icns "$APP/Contents/Resources/"; fi
codesign --force --sign - "$APP"
echo "Built $APP"

if [[ $DMG == 1 ]]; then
    # Install window: Resources/DMGBackground.tiff (redraw with scripts/make-dmg-background.sh) is 660x420 pt.
    # Rustle sits at (170,170), Applications at (490,170); both match the art.
    VOL=Rustle
    RW="$(mktemp -d)/rw.dmg"
    OUT=build/Rustle.dmg
    # Detach stale mounts of an earlier run first (only volumes named exactly Rustle that came from a dmg).
    for dev in $(hdiutil info | awk '/^\/dev\/disk/ {d=$1} /\/Volumes\/Rustle( [0-9]+)?$/ {print d}' | sort -u); do
        hdiutil detach -quiet "$dev" || hdiutil detach -quiet -force "$dev" || true
    done
    hdiutil create -quiet -size 40m -fs HFS+ -volname "$VOL" -ov "$RW"
    MOUNT="$(hdiutil attach -nobrowse -noverify -noautoopen -readwrite "$RW" | awk -F'\t' '/\/Volumes\// {print $NF}')"
    cp -R "$APP" "$MOUNT/"
    ln -s /Applications "$MOUNT/Applications"
    mkdir "$MOUNT/.background"
    cp Resources/DMGBackground.tiff "$MOUNT/.background/background.tiff"
    SetFile -a V "$MOUNT/.background"
    # Finder remembers the layout in the volume's .DS_Store. 28 pt extra is the title bar.
    osascript <<OSA
tell application "Finder"
    tell disk "$VOL"
        open
        set current view of container window to icon view
        set toolbar visible of container window to false
        set statusbar visible of container window to false
        set sidebar width of container window to 0
        set the bounds of container window to {200, 120, 860, 568}
        set opts to the icon view options of container window
        set arrangement of opts to not arranged
        set icon size of opts to 128
        set text size of opts to 13
        set background picture of opts to file ".background:background.tiff"
        set position of item "Rustle.app" of container window to {170, 170}
        set position of item "Applications" of container window to {490, 170}
        update without registering applications
        delay 2
        close
    end tell
end tell
OSA
    # The volume icon goes in last: Finder drops it while it lays out the window.
    cp Resources/AppIcon.icns "$MOUNT/.VolumeIcon.icns"
    SetFile -a V "$MOUNT/.VolumeIcon.icns"
    SetFile -a C "$MOUNT"
    sync
    sleep 2
    chmod -Rf go-w "$MOUNT" || true
    hdiutil detach -quiet "$MOUNT" || { sleep 3; hdiutil detach -quiet -force "$MOUNT"; }
    rm -f "$OUT"
    hdiutil convert -quiet "$RW" -format UDZO -imagekey zlib-level=9 -o "$OUT"
    rm -rf "$(dirname "$RW")"
    echo "Built $OUT"
fi

if [[ $INSTALL == 1 ]]; then
    # Quit a running copy first so the new one can take its place.
    osascript -e 'tell application id "io.github.germanndarian.Rustle" to quit' >/dev/null 2>&1 || true
    pkill -x Rustle 2>/dev/null || true
    sleep 1
    rm -rf /Applications/Rustle.app
    ditto "$APP" /Applications/Rustle.app
    mdimport /Applications/Rustle.app 2>/dev/null || true
    open /Applications/Rustle.app
    echo "Installed /Applications/Rustle.app"
fi
