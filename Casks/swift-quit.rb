cask "swift-quit" do
  version "1.0.1"
  sha256 "1074faf454be1191e83a5bdb7806d3bdcb240fd7952df396c39319d29f5b307a"

  url "https://github.com/grievouz/homebrew-tap/releases/download/swift-quit-#{version}/swift-quit-#{version}-universal.zip"
  name "Swift Quit"
  desc "Quit apps after their last window closes"
  homepage "https://github.com/grievouz/swift-quit"

  depends_on macos: :ventura

  app "Swift Quit.app"

  uninstall quit: "io.github.grievouz.SwiftQuit"

  zap trash: "~/Library/Preferences/io.github.grievouz.SwiftQuit.plist"

  caveats do
    <<~EOS
      Enable Swift Quit in System Settings > Privacy & Security > Accessibility.
    EOS
  end
end
