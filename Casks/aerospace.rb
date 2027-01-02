cask "aerospace" do
  version "0.1.10"
  sha256 "8ebc68294c3ef1ac8231ea635de42d81610865d9a3ee1bf7a5ae7f5bcf8499f6"

  url "https://github.com/grievouz/homebrew-tap/releases/download/aerospace-#{version}/AeroSpace-v#{version}.zip"
  name "AeroSpace"
  desc "Tiling window manager with per-monitor workspaces"
  homepage "https://github.com/grievouz/AeroSpace"

  conflicts_with cask: "aerospace-dev"
  depends_on macos: :ventura

  app "AeroSpace-v#{version}/AeroSpace.app"
  binary "AeroSpace-v#{version}/bin/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/zsh/_aerospace",
         target: "#{HOMEBREW_PREFIX}/share/zsh/site-functions/_aerospace"
  binary "AeroSpace-v#{version}/shell-completion/bash/aerospace",
         target: "#{HOMEBREW_PREFIX}/etc/bash_completion.d/aerospace"
  binary "AeroSpace-v#{version}/shell-completion/fish/aerospace.fish",
         target: "#{HOMEBREW_PREFIX}/share/fish/vendor_completions.d/aerospace"

  Dir["#{staged_path}/AeroSpace-v#{version}/manpage/*.1"].each { |man| manpage man }
end
