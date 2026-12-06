#!/bin/sh
# The release packager fills in the HTTPS address and the hashes of the bundles.
set -eu

install_release() {
  [ "$(uname -s)" = Linux ] || { echo "TheSpotCloud necesita Linux." >&2; return 1; }
  case "$(uname -m)" in
    x86_64|amd64) arch=amd64 ;;
    aarch64|arm64) arch=arm64 ;;
    *) echo "Se necesita un Linux de 64 bits para amd64 o arm64." >&2; return 1 ;;
  esac
  case "$arch" in
    amd64) digest=ff258166ee570e2234e2a57c904bda9233903254fc326fee9ccb9cc6c87e235c ;;
    arm64) digest=f5c1e2302e74b0789d82822295bf414a1aaf7310fbf41a80ec025ec9853e69fd ;;
    *) echo "Esta versión no incluye Linux $arch." >&2; return 1 ;;
  esac
  release_url=https://github.com/gjuc-momo/thespotcloud-downloads/releases/download/v0.1.16
  work="$(mktemp -d)"
  trap 'rm -rf "$work"' EXIT
  trap 'exit 1' HUP INT TERM
  bundle="thespotcloud-linux-$arch.tar.gz"
  printf 'Descargando TheSpotCloud para linux/%s…\n' "$arch"
  curl --proto '=https' --proto-redir '=https' -fsSL --retry 2 "$release_url/$bundle" -o "$work/$bundle"
  (cd "$work" && printf '%s  %s\n' "$digest" "$bundle" | sha256sum -c -)
  tar -xzf "$work/$bundle" -C "$work"
  sh "$work/thespotcloud/install-bundle.sh"
}

install_release
