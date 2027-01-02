#!/usr/bin/env bash
# Checks the release keystore in ANDROID_KEYSTORE_BASE64 before a version bump,
# so a wrong or missing signing secret stops the release before anything is
# pushed. Ported from BlockDrop's signing-preflight job.
set -euo pipefail
umask 077

repo_root=$(git rev-parse --show-toplevel)
policy_file="$repo_root/android/signing-policy.properties"
expected=$(sed -n 's/^githubReleaseCertificateSha256=//p' "$policy_file" | tr '[:upper:]' '[:lower:]' | tr -cd '0-9a-f')
for variable in ANDROID_KEYSTORE_BASE64 ANDROID_STORE_PASSWORD ANDROID_KEY_ALIAS; do
  [[ -n "${!variable:-}" ]] || { echo "Missing release signing secret: $variable" >&2; exit 1; }
done
keystore=$(mktemp)
trap 'rm -f "$keystore"' EXIT
printf '%s' "$ANDROID_KEYSTORE_BASE64" | base64 --decode > "$keystore"
listing=$(keytool -list -v -keystore "$keystore" -alias "$ANDROID_KEY_ALIAS" -storepass:env ANDROID_STORE_PASSWORD) || {
  echo "Could not read the release keystore; check ANDROID_STORE_PASSWORD and ANDROID_KEY_ALIAS" >&2
  exit 1
}
actual=$(sed -n 's/.*SHA256: //p' <<< "$listing" | head -n 1 | tr '[:upper:]' '[:lower:]' | tr -cd '0-9a-f')
if [[ "$actual" != "$expected" ]]; then
  echo "Release keystore has the wrong certificate: expected $expected, got ${actual:-<missing>}" >&2
  exit 1
fi
echo "Release keystore matches $expected"
