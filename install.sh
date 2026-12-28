#!/bin/sh
# POSIX installer for Serum (https://github.com/JRH89/serum)
# Downloads the prebuilt release archive, verifies SHA-256 against SHA256SUMS.txt,
# and installs `serum` into ${SERUM_INSTALL_DIR:-$HOME/.local/bin}.
set -eu

REPO="${SERUM_REPO:-JRH89/serum}"
INSTALL_DIR="${SERUM_INSTALL_DIR:-$HOME/.local/bin}"

say() { printf '%s\n' "$*"; }
die() { printf 'serum-install: %s\n' "$*" >&2; exit 1; }

platform=$(uname -sm)
case "$platform" in
  "Linux x86_64") target="linux-x86_64" ;;
  "Darwin arm64") target="macos-arm64" ;;
  *) die "no prebuilt binary for $platform — build from source with: git clone https://github.com/$REPO && cd serum && blood build -o serum" ;;
esac

if [ -n "${SERUM_VERSION:-}" ]; then
  tag="$SERUM_VERSION"
  case "$tag" in
    v*) ;;
    *) tag="v$tag" ;;
  esac
  base="https://github.com/$REPO/releases/download/$tag"
else
  base="https://github.com/$REPO/releases/latest/download"
fi

archive="serum-$target.tar.gz"
tmp=$(mktemp -d "${TMPDIR:-/tmp}/serum-install.XXXXXX")
cleanup() { rm -rf "$tmp"; }
trap cleanup EXIT

say "Downloading $archive from $REPO..."
curl -fsSL "$base/$archive" -o "$tmp/$archive" || die "failed to download $base/$archive"
curl -fsSL "$base/SHA256SUMS.txt" -o "$tmp/SHA256SUMS.txt" || die "failed to download SHA256SUMS.txt"

(
  cd "$tmp"
  grep "  $archive\$" SHA256SUMS.txt > archive.sha256 || die "no checksum entry for $archive"
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c archive.sha256 >/dev/null || die "SHA-256 verification failed"
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 -c archive.sha256 >/dev/null || die "SHA-256 verification failed"
  else
    die "neither sha256sum nor shasum found on PATH"
  fi
)

tar -xzf "$tmp/$archive" -C "$tmp" || die "failed to extract $archive"
[ -x "$tmp/serum" ] || die "expected executable 'serum' inside archive"

mkdir -p "$INSTALL_DIR"
mv "$tmp/serum" "$INSTALL_DIR/serum"
chmod 0755 "$INSTALL_DIR/serum"

say "Installed serum to $INSTALL_DIR/serum"
"$INSTALL_DIR/serum" --version

case ":${PATH:-}:" in
  *":$INSTALL_DIR:"*) ;;
  *)
    say ""
    say "Add $INSTALL_DIR to your PATH:"
    say "  export PATH=\"$INSTALL_DIR:\$PATH\""
    ;;
esac
