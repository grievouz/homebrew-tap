cask "panekiller" do
  version "0.1.1"
  sha256 "f54fabc190a71b778eef07a83221cf57f3148aeeb77633f710add0a35ad3b881"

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
