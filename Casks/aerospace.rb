cask "aerospace" do
  version "0.1.5"
  sha256 "3e6bef4bf0fb4dc2c9f308b8826afd632f2e7bb5791dc9e3f1eb2826726d8c01"

  url "https://github.com/grievouz/AeroSpace/releases/download/per-monitor-v#{version}/AeroSpace-v#{version}.zip"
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
