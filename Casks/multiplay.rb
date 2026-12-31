cask "multiplay" do
  version "0.2.0"
  sha256 "dc52c385aec800f3881b87dbdc7ba942f665183722150f40e77ddc241300d20b"

  url "https://github.com/grievouz/multiplay/releases/download/v#{version}/multiplay-#{version}-arm64.zip"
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
