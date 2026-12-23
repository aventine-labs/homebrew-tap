#!/usr/bin/env bash
set -euo pipefail

# Fetch published SHA256SUMS from GitHub Releases and patch Formula/<repo>.rb
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <repo-name> <version-without-v>" >&2
  echo "Example: $0 pdf-veil-scan 0.2.1" >&2
  exit 1
fi

REPO="$1"
VER="$2"
FORMULA="Formula/${REPO}.rb"
if [ ! -f "${FORMULA}" ]; then
  echo "ERROR: Formula not found: ${FORMULA}" >&2
  exit 1
fi

SUMS_URL="https://github.com/aventine-labs/${REPO}/releases/download/v${VER}/SHA256SUMS"
TMP_SUMS="$(mktemp)"
trap 'rm -f "${TMP_SUMS}"' EXIT

curl -fsSL "${SUMS_URL}" -o "${TMP_SUMS}"
echo "Downloaded ${SUMS_URL}:"
cat "${TMP_SUMS}"

replace_sha() {
  local pattern="$1"
  local placeholder="$2"
  local sha
  sha="$(awk -v pat="${pattern}" '$2 ~ pat { print $1; exit }' "${TMP_SUMS}")"
  if [ -n "${sha}" ]; then
    sed -i -E "s/${placeholder}/${sha}/g" "${FORMULA}"
    echo "Updated ${placeholder} -> ${sha}"
  fi
}

replace_sha "darwin-arm64\.tar\.gz$" "PENDING_RELEASE_SHA256_DARWIN_ARM64"
replace_sha "darwin-x86_64\.tar\.gz$" "PENDING_RELEASE_SHA256_DARWIN_X86_64"
replace_sha "linux-x86_64(-musl)?\.tar\.gz$" "PENDING_RELEASE_SHA256_LINUX_X86_64"
replace_sha "linux-aarch64\.tar\.gz$" "PENDING_RELEASE_SHA256_LINUX_AARCH64"
