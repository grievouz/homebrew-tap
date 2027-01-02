cask "panekiller" do
  version "0.1.0"
  sha256 "bd5e230797df25bb1c115f8aa7a66634bb7046f5df6ae5dc5d841f7b817b6ade"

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
