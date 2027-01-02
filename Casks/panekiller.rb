cask "panekiller" do
  version "0.1.3"
  sha256 "8c7663c34107d5017cedff239ec76616836cb9063b8fff814b6492d1760287fe"

  url "https://github.com/grievouz/panekiller/releases/download/v#{version}/Panekiller-#{version}-arm64.zip"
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
      It is not notarized by Apple, so macOS may ask you to allow it in
      System Settings > Privacy & Security the first time.
    EOS
  end
end
