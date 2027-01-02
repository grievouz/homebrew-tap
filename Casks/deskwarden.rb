cask "deskwarden" do
  version "0.1.6"
  sha256 "58967ab1ad518227f110d6f1a775583e226d3041298e8dc99077fad9b678ca89"

  url "https://github.com/grievouz/homebrew-tap/releases/download/deskwarden-#{version}/Deskwarden-#{version}-arm64.zip"
  name "Deskwarden"
  desc "Menu bar SSH agent and secrets socket for Bitwarden vaults"
  homepage "https://github.com/grievouz/deskwarden"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Deskwarden.app"
  uninstall quit: "io.github.grievouz.deskwarden"
end
