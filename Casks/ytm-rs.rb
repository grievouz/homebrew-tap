cask "ytm-rs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.2"
  sha256 arm:   "424fc2e160cabca167e5b6f95d5d2536c56c69966ab360326e90a538679faea9",
         intel: "f7b7d589334aa64bc813efb08c5de44934372b55a81a0ec0a1b5de07d69b6f1e"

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
      This is ytm-rs's own build, signed by grievouz and notarized by Apple.
      When it updates itself, it goes back to the build without that.
    EOS
  end
end
