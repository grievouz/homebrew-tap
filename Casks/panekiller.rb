cask "panekiller" do
  version "0.1.2"
  sha256 "e9dfbcf2ef0828486fd19bdf1b4b3e64a44b7d69dc2ea984cdd5edf228cdc3e0"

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
      It is ad-hoc signed and not notarized by Apple, so macOS asks for the
      Accessibility permission again after each update.
    EOS
  end
end
