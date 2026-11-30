cask "magic-clip" do
  version "0.1.6"
  sha256 "33aee31c059e7528390771d0d2f523c75f01069f6003978e62122fb73bde5121"

  url "https://github.com/Dunn-Kim/magic-clips/releases/download/v#{version}/Magic-Clip-#{version}.dmg"
  name "Magic Clip"
  desc "Shrink video files while keeping resolution and visual quality"
  homepage "https://github.com/Dunn-Kim/magic-clips"

  depends_on arch: :arm64
  depends_on formula: "ffmpeg"
  depends_on macos: :sonoma

  app "Magic Clip.app"

  zap trash: "~/Library/Preferences/local.magic-clip.plist"

  caveats <<~EOS
    Magic Clip is not notarized by Apple. On first launch, close the warning, then open
    System Settings > Privacy & Security and click "Open Anyway". You only need to do this once.
  EOS
end
