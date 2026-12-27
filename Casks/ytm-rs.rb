cask "ytm-rs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "b98d0d41d1d39b1d96f1d81dc1429b8334b1dd43f5ca46e5984d31f2d36e07e5",
         intel: "5767155f6c710211a075aaf2e76487834145146b71fa3c5c35352ec8377c7e8b"

  url "https://github.com/grapedjuice/ytm-rs/releases/download/v#{version}/ytm-rs-setup-#{version}-macos-#{arch}.dmg"
  name "ytm-rs"
  desc "Native YouTube Music desktop app"
  homepage "https://github.com/grapedjuice/ytm-rs"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "ytm-rs.app"

  uninstall quit: "io.github.grapedjuice.ytm-rs"

  zap trash: [
    "~/Library/Application Support/ytm-rs",
    "~/Library/Caches/io.github.grapedjuice.ytm-rs",
    "~/Library/Preferences/io.github.grapedjuice.ytm-rs.plist",
    "~/Library/Saved Application State/io.github.grapedjuice.ytm-rs.savedState",
    "~/Library/WebKit/io.github.grapedjuice.ytm-rs",
  ]

  caveats do
    <<~EOS
      ytm-rs is not notarized by Apple. If macOS blocks it on first launch, run:
        xattr -dr com.apple.quarantine #{appdir}/ytm-rs.app
    EOS
  end
end
