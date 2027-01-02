cask "alacritty" do
  version "0.17.0"
  sha256 "adb9852ac078062187e463321fc2fdb1499111959351638ac3b6f3a8a0b2bf99"

  url "https://github.com/grievouz/homebrew-tap/releases/download/alacritty-#{version}/Alacritty-#{version}.zip"
  name "Alacritty"
  desc "GPU-accelerated terminal emulator"
  homepage "https://github.com/alacritty/alacritty/"

  livecheck do
    url "https://github.com/alacritty/alacritty"
    strategy :github_latest
  end

  depends_on :macos

  app "Alacritty.app"
  binary "#{appdir}/Alacritty.app/Contents/MacOS/alacritty"
  binary "#{appdir}/Alacritty.app/Contents/Resources/61/alacritty",
         target: "#{ENV.fetch("TERMINFO", "~/.terminfo")}/61/alacritty"
  binary "#{appdir}/Alacritty.app/Contents/Resources/61/alacritty-direct",
         target: "#{ENV.fetch("TERMINFO", "~/.terminfo")}/61/alacritty-direct"
  manpage "#{appdir}/Alacritty.app/Contents/Resources/alacritty.1.gz"
  manpage "#{appdir}/Alacritty.app/Contents/Resources/alacritty.5.gz"
  manpage "#{appdir}/Alacritty.app/Contents/Resources/alacritty-msg.1.gz"
  manpage "#{appdir}/Alacritty.app/Contents/Resources/alacritty-bindings.5.gz"
  bash_completion "#{appdir}/Alacritty.app/Contents/Resources/completions/alacritty.bash"
  zsh_completion "#{appdir}/Alacritty.app/Contents/Resources/completions/_alacritty"
  fish_completion "#{appdir}/Alacritty.app/Contents/Resources/completions/alacritty.fish"

  zap trash: [
    "~/Library/Preferences/org.alacritty.plist",
    "~/Library/Saved Application State/org.alacritty.savedState",
  ]

  caveats do
    <<~EOS
      Alacritty is ad-hoc signed and not notarized by Apple.
      The upstream homebrew/cask entry was disabled for that reason on 2026-09-01.
    EOS
  end
end
