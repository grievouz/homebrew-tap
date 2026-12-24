cask "aerospace" do
  version "0.1.9"
  sha256 "5b4066385c6e7476240af72707856c235cde88f34d1c109bf9c4b17eb924826e"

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
