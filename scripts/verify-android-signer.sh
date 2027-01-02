#!/usr/bin/env bash
# Fails unless every given APK is signed with the public release certificate
# and carries the production package ID from android/signing-policy.properties.
# Ported from Flex's verify-android-release-signing.sh.
set -euo pipefail

repo_root=$(git rev-parse --show-toplevel)
policy_file="$repo_root/android/signing-policy.properties"
expected=$(sed -n 's/^githubReleaseCertificateSha256=//p' "$policy_file" | tr '[:upper:]' '[:lower:]' | tr -cd '0-9a-f')
expected_package=$(sed -n 's/^productionApplicationId=//p' "$policy_file")
if [[ ${#expected} -ne 64 || -z "$expected_package" ]]; then
  echo "Invalid signing policy in $policy_file" >&2
  exit 2
fi

find_build_tool() {
  local name=$1 sdk
  if command -v "$name" >/dev/null 2>&1; then command -v "$name"; return; fi
  for sdk in "${ANDROID_SDK_ROOT:-}" "${ANDROID_HOME:-}" /usr/local/lib/android/sdk /opt/android-sdk "$HOME/Android/Sdk"; do
    [[ -n "$sdk" && -d "$sdk/build-tools" ]] || continue
    find "$sdk/build-tools" -mindepth 2 -maxdepth 2 -type f -name "$name" -print | sort -V | tail -n 1
  done | tail -n 1
}
apksigner_bin=$(find_build_tool apksigner)
aapt_bin=$(find_build_tool aapt)
[[ -n "$apksigner_bin" && -n "$aapt_bin" ]] || { echo "Could not find apksigner and aapt" >&2; exit 2; }
[[ $# -gt 0 ]] || { echo "Usage: $0 <apk> [apk ...]" >&2; exit 2; }

for apk in "$@"; do
  [[ -f "$apk" ]] || { echo "APK not found: $apk" >&2; exit 2; }
  actual=$("$apksigner_bin" verify --print-certs "$apk" | sed -n 's/.*certificate SHA-256 digest: //p' | head -n 1 | tr '[:upper:]' '[:lower:]' | tr -cd '0-9a-f')
  if [[ "$actual" != "$expected" ]]; then
    echo "Wrong signer for $apk: expected $expected, got ${actual:-<missing>}" >&2
    exit 1
  fi
  package=$("$aapt_bin" dump badging "$apk" | sed -n "s/^package: name='\([^']*\)'.*/\1/p" | head -n 1)
  if [[ "$package" != "$expected_package" ]]; then
    echo "Wrong package ID for $apk: expected $expected_package, got ${package:-<missing>}" >&2
    exit 1
  fi
  echo "Verified $apk ($package, signer $actual)"
done
