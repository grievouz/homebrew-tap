cask "multiplay" do
  version "0.2.0"
  sha256 "1b52f2ee43ec7e3c42e4836edfef32df899d70052dc8d854c61df2bfb77f5b76"

  url "https://github.com/grievouz/homebrew-tap/releases/download/multiplay-#{version}/multiplay-#{version}.zip"
  name "multiplay"
  desc "Play and mix many YouTube videos at once"
  homepage "https://github.com/grievouz/multiplay"

  depends_on arch: :arm64
  depends_on formula: "ffmpeg"
  depends_on macos: :sequoia

  app "multiplay.app"

  uninstall quit: "io.github.grievouz.multiplay"

  zap trash: "~/Library/Application Support/multiplay"

  caveats do
    <<~EOS
      multiplay is ad-hoc signed and not notarized by Apple.
      It downloads yt-dlp when it is first opened.
    EOS
  end
end
