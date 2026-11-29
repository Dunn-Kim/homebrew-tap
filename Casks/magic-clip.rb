cask "magic-clip" do
  version "0.1.2"
  sha256 "48d77ab87b64982862b27fc8242c3e35ae7a973806a6b7d7f44f45d09ce09b20"

  url "https://github.com/Dunn-Kim/magic-clip/releases/download/v#{version}/Magic-Clip-#{version}.dmg"
  name "Magic Clip"
  desc "Shrink video files while keeping resolution and visual quality"
  homepage "https://github.com/Dunn-Kim/magic-clip"

  depends_on arch: :arm64
  depends_on formula: ["ffmpeg", "ab-av1"]
  depends_on macos: :golden_gate

  app "Magic Clip.app"

  zap trash: "~/Library/Preferences/local.magic-clip.plist"

  caveats <<~EOS
    Magic Clip is not notarized by Apple. On first launch, close the warning, then open
    System Settings > Privacy & Security and click "Open Anyway". You only need to do this once.
  EOS
end
