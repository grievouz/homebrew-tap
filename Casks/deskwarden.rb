cask "deskwarden" do
  version "0.1.6"
  sha256 "2554f90e66ecff985c7842afc51210b4747d40e940006aa4eadf44ad4bb37b0f"

  url "https://github.com/grievouz/deskwarden/releases/download/v#{version}/Deskwarden-#{version}-arm64.zip"
  name "Deskwarden"
  desc "Menu bar SSH agent and secrets socket for Bitwarden vaults"
  homepage "https://github.com/grievouz/deskwarden"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Deskwarden.app"
  uninstall quit: "io.github.grievouz.deskwarden"
end
