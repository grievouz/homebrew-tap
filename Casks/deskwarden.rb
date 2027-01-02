cask "deskwarden" do
  version "0.1.3"
  sha256 "6b966e9d66981aa78cc586ad0ee3a60ae338cbcc0af58148a3d6e25dc82b3af8"

  url "https://github.com/grievouz/homebrew-tap/releases/download/deskwarden-#{version}/Deskwarden-#{version}-arm64.zip"
  name "Deskwarden"
  desc "Menu bar SSH agent and secrets socket for Bitwarden vaults"
  homepage "https://github.com/grievouz/deskwarden"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Deskwarden.app"
  uninstall quit: "io.github.grievouz.deskwarden"
end
