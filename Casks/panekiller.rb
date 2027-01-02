cask "panekiller" do
  version "0.1.3"
  sha256 "cc173abfb2ed3e6a3831fa798c47374e0e44cee5227e029badff43ac71564e23"

  url "https://github.com/grievouz/homebrew-tap/releases/download/panekiller-#{version}/Panekiller-#{version}.zip"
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
