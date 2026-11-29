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
    amd64) digest=fe0122c5cd97cbc872c3ac508690f0e27470ccbac575e27c6b8398f09305d89c ;;
    arm64) digest=255785b0fd657d152ce904af55d9156384407b16804fe1f8450a6cc274e05bdb ;;
    *) echo "Esta versión no incluye Linux $arch." >&2; return 1 ;;
  esac
  release_url=https://github.com/gjuc-momo/thespotcloud-downloads/releases/download/v0.1.2-rc.1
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
