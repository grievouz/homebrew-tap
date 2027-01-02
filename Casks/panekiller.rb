cask "panekiller" do
  version "0.1.5"
  sha256 "6dd7d932afe412a66fcd3bd648cb62b12ebf0641aa7cc8c8d99e39c2bbad7015"

  url "https://github.com/grievouz/homebrew-tap/releases/download/panekiller-#{version}/Panekiller-#{version}-arm64.zip"
  name "Panekiller"
  desc "Tiling window manager with workspaces"
  homepage "https://github.com/grievouz/panekiller"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Panekiller.app"
  binary "#{appdir}/Panekiller.app/Contents/MacOS/pane"

  uninstall quit: "io.github.grievouz.panekiller"

  zap trash: [
    "~/.panekiller.toml",
    "~/Library/Application Support/Panekiller",
  ]

  caveats do
    <<~EOS
      Quit every other window manager before you open Panekiller.
    EOS
  end
end
