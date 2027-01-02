#!/usr/bin/env bash
# sign.sh FROM TO: signs everything in the archives in FROM with the Developer ID, has Apple notarize it, and packs it
# into TO again. Disk images come out as zips. $ENTITLEMENTS is an optional file for the apps.
set -euo pipefail

from="$1" to="$2"
dir="$(mktemp -d)"
keychain="$dir/signing.keychain-db"
trap 'security delete-keychain "$keychain" 2>/dev/null || true; rm -rf "$dir"' EXIT

mkdir "$dir/files"
for archive in "$from"/*; do
  into="$dir/files/$(basename "$archive")"
  mkdir "$into"
  case "$archive" in
    *.dmg)
      mkdir "$dir/dmg"
      hdiutil attach -quiet -nobrowse -readonly -mountpoint "$dir/dmg" "$archive"
      for app in "$dir/dmg"/*.app; do ditto "$app" "$into/$(basename "$app")"; done
      hdiutil detach -quiet "$dir/dmg"
      rmdir "$dir/dmg"
      ;;
    *.zip) ditto -xk "$archive" "$into" ;;
    *.tar.gz) tar -xzf "$archive" -C "$into" ;;
  esac
done

password="$(openssl rand -hex 16)"
base64 --decode <<<"$CERTIFICATE" > "$dir/id.p12"
security create-keychain -p "$password" "$keychain"
security unlock-keychain -p "$password" "$keychain"
security import "$dir/id.p12" -k "$keychain" -P "$CERTIFICATE_PASSWORD" -T /usr/bin/codesign
security set-key-partition-list -S apple-tool:,apple: -s -k "$password" "$keychain" > /dev/null
security list-keychains -d user -s "$keychain" login.keychain-db

sign() {
  codesign --force --options runtime --timestamp --keychain "$keychain" --sign "Developer ID Application" "$@"
  # macOS ties permissions to who signed it, so this may never change by accident.
  codesign --verify --strict -R='anchor apple generic and certificate leaf[subject.OU] = "GBQ84XFHF3"' "${@: -1}"
  signed=$((signed + 1))
}
signed=0
# From the inside out: libraries and tools first, then the apps around them, which also signs their main program.
while IFS= read -r -d '' file; do
  [[ "$(file -b "$file")" == Mach-O* ]] || continue
  contents="${file%/MacOS/*}"
  if [[ "$contents" != "$file" && "$(plutil -extract CFBundleExecutable raw "$contents/Info.plist")" == "$(basename "$file")" ]]; then continue; fi
  sign "$file"
done < <(find "$dir/files" -type f -print0)
while IFS= read -r -d '' app; do
  sign ${ENTITLEMENTS:+--entitlements "$ENTITLEMENTS"} "$app"
done < <(find "$dir/files" -depth \( -name '*.framework' -o -name '*.app' \) -type d -print0)
((signed > 0)) || { echo "::error::there was nothing to sign"; exit 1; }

printf '%s\n' "$NOTARY_KEY" > "$dir/key.p8"
notary=(--key "$dir/key.p8" --key-id "$NOTARY_KEY_ID" --issuer "$NOTARY_ISSUER")
ditto -c -k "$dir/files" "$dir/files.zip"
xcrun notarytool submit "$dir/files.zip" "${notary[@]}" --wait --timeout 5h --output-format json > "$dir/result.json" || true
cat "$dir/result.json"
if [[ "$(plutil -extract status raw "$dir/result.json")" != Accepted ]]; then
  xcrun notarytool log "$(plutil -extract id raw "$dir/result.json")" "${notary[@]}" || true
  echo "::error::Apple didn't notarize it"
  exit 1
fi
# Only apps can carry the ticket with them. macOS asks Apple about the rest.
while IFS= read -r -d '' app; do
  xcrun stapler staple "$app"
  spctl --assess --type execute --verbose "$app"
done < <(find "$dir/files" -name '*.app' -type d -prune -print0)

mkdir -p "$to"
to="$(cd "$to" && pwd)"
for files in "$dir/files"/*; do
  name="$(basename "$files")"
  case "$name" in
    *.tar.gz) (cd "$files" && COPYFILE_DISABLE=1 tar -czf "$to/$name" -- *) ;;
    *) ditto -c -k "$files" "$to/${name%.*}.zip" ;;
  esac
done
ls -l "$to"
