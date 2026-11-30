cask "magic-clip" do
  version "0.1.4"
  sha256 "61e2af27926539024d17b69211e661b232f6db1f6b4f4e7865b095487e5a4131"

  url "https://github.com/Dunn-Kim/magic-clips/releases/download/v#{version}/Magic-Clip-#{version}.dmg"
  name "Magic Clip"
  desc "Shrink video files while keeping resolution and visual quality"
  homepage "https://github.com/Dunn-Kim/magic-clips"

  depends_on arch: :arm64
  depends_on formula: ["ffmpeg", "ab-av1"]
  depends_on macos: :sonoma

  app "Magic Clip.app"

  zap trash: "~/Library/Preferences/local.magic-clip.plist"

  caveats <<~EOS
    Magic Clip is not notarized by Apple. On first launch, close the warning, then open
    System Settings > Privacy & Security and click "Open Anyway". You only need to do this once.
  EOS
end
