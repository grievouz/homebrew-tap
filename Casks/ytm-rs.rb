cask "ytm-rs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "239cc2e75e6fdf6a0dcac6736a2f3f8a61f5be1a5153cd31d529f1dead52db99",
         intel: "bd9ca495e1b6091572d1a745253cc1ca12df9a1d304fa71f5176fd36864ec6cb"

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
