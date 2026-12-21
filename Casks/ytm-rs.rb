cask "ytm-rs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "ac4b9f366f5e7123ff9b8ebe49289b5cf3dc69c969d440acc702e5889522bd5c",
         intel: "67b50d2cb84a1c4724649c40d4fed12b77bfdd306ed26f141cb4c802479baaed"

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
