#!/usr/bin/env bash
# Signs $APP with the Developer ID, lets Apple notarize it, and attaches the ticket.
set -euo pipefail

dir="$(mktemp -d)"
keychain="$dir/signing.keychain-db"
trap 'security delete-keychain "$keychain" 2>/dev/null || true; rm -rf "$dir"' EXIT

password="$(openssl rand -hex 16)"
base64 --decode <<<"$CERTIFICATE" > "$dir/id.p12"
security create-keychain -p "$password" "$keychain"
security unlock-keychain -p "$password" "$keychain"
security import "$dir/id.p12" -k "$keychain" -P "$CERTIFICATE_PASSWORD" -T /usr/bin/codesign
security set-key-partition-list -S apple-tool:,apple: -s -k "$password" "$keychain" > /dev/null
security list-keychains -d user -s "$keychain" login.keychain-db

codesign --force --options runtime --timestamp --keychain "$keychain" \
  ${ENTITLEMENTS:+--entitlements "$ENTITLEMENTS"} --sign "Developer ID Application" "$APP"
# macOS ties permissions to who signed the app, so this may never change by accident.
codesign --verify --strict -R='anchor apple generic and certificate leaf[subject.OU] = "GBQ84XFHF3"' "$APP"

printf '%s\n' "$NOTARY_KEY" > "$dir/key.p8"
notary=(--key "$dir/key.p8" --key-id "$NOTARY_KEY_ID" --issuer "$NOTARY_ISSUER")
ditto -c -k --keepParent "$APP" "$dir/app.zip"
xcrun notarytool submit "$dir/app.zip" "${notary[@]}" --wait --timeout 30m --output-format json > "$dir/result.json" || true
cat "$dir/result.json"
if [[ "$(plutil -extract status raw "$dir/result.json")" != Accepted ]]; then
  xcrun notarytool log "$(plutil -extract id raw "$dir/result.json")" "${notary[@]}" || true
  echo "::error::Apple didn't notarize $APP"
  exit 1
fi
xcrun stapler staple "$APP"
spctl --assess --type execute --verbose "$APP"
