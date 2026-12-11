#!/bin/sh
# bump.sh VERSION [SHA256]
#
# Rewrites Casks/iron-link.rb for an iron-link release. Without SHA256 the
# hash is read from the release's iron-link-VERSION-darwin-arm64.pkg.sha256
# asset. Does not commit.
set -eu

VERSION=${1:?usage: bump.sh VERSION [SHA256]}
VERSION=${VERSION#v}
REPO=https://github.com/grimnir-sidskegg/iron-link
PKG="iron-link-$VERSION-darwin-arm64.pkg"

if [ $# -ge 2 ]; then
    SHA=$2
else
    SHA=$(curl -fsSL "$REPO/releases/download/v$VERSION/$PKG.sha256" | awk '{print $1}')
fi
case "$SHA" in
    *[!0-9a-f]* | "") echo "bad sha256: '$SHA'" >&2; exit 1 ;;
esac
[ ${#SHA} -eq 64 ] || { echo "bad sha256 length: '$SHA'" >&2; exit 1; }

cd "$(dirname "$0")"
cat > Casks/iron-link.rb <<CASK
cask "iron-link" do
  version "$VERSION"
  sha256 "$SHA"

  url "$REPO/releases/download/v#{version}/iron-link-#{version}-darwin-arm64.pkg"
  name "iron-link"
  desc "Desktop proxy orchestrator with a sing-box and xray daemon"
  homepage "$REPO"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  pkg "iron-link-#{version}-darwin-arm64.pkg"

  uninstall launchctl: "org.iron-link.daemon",
            pkgutil:   "org.iron-link.pkg",
            delete:    "/Library/LaunchDaemons/org.iron-link.daemon.plist"

  zap delete: "/Library/Logs/iron-link",
      trash:  "~/Library/Application Support/iron-link"
end
CASK
echo "Casks/iron-link.rb -> $VERSION ($SHA)"
