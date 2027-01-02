cask "ytm-rs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.2"
  sha256 arm:   "d85c973ee3e6c148b3881a091a78bf49afb8748459832e2edc45d74c870f63af",
         intel: "e94b7d97708189a3527e281f337e8a5ca9b260bb0de51597b0aefeed512f62ba"

  url "https://github.com/grievouz/homebrew-tap/releases/download/ytm-rs-#{version}/ytm-rs-setup-#{version}-macos-#{arch}.zip"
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
