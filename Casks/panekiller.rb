cask "panekiller" do
  version "0.1.4"
  sha256 "07f5b44630b9686d94fcc2f48707172ea07057cc1fee429019c638eb80c8e2e2"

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
