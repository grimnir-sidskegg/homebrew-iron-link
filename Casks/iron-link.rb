cask "iron-link" do
  version "0.4.0"
  sha256 "093be797c35d1583608b9aba739b23e8c66f32f40bc13e74944fb97f972bb215"

  url "https://github.com/grimnir-sidskegg/iron-link/releases/download/v#{version}/iron-link-#{version}-darwin-arm64.pkg"
  name "iron-link"
  desc "Desktop proxy orchestrator with a sing-box and xray daemon"
  homepage "https://github.com/grimnir-sidskegg/iron-link"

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
