cask "deskwarden" do
  version "0.1.3"
  sha256 "9c8abfedb954f5910f3a5f4a7a2b8dbfebc92e92601c6cb6631767fa9411a273"

  url "https://github.com/grievouz/deskwarden/releases/download/v#{version}/Deskwarden-#{version}-arm64.zip"
  name "Deskwarden"
  desc "Menu bar SSH agent and secrets socket for Bitwarden vaults"
  homepage "https://github.com/grievouz/deskwarden"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Deskwarden.app"
  uninstall quit: "io.github.grievouz.deskwarden"

  caveats do
    <<~EOS
      Deskwarden is ad-hoc signed and not notarized by Apple.
      Updates may require renewed Keychain access.
    EOS
  end
end
