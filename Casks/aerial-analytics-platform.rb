cask "aerial-analytics-platform" do
  version "2.12.11"
  sha256 "c49bfe2d020f5af1e16b434cac8df1e19e73871974d80abf8a6124e99b4d9fa7"

  url "https://github.com/Lambdasz/Aerial-Analytics-Platform/releases/download/v#{version}/aerial-analytics-platform_#{version}_universal.dmg"
  name "Aerial Analytics Platform"
  desc "Process and analyse RGB aerial imagery from drones"
  homepage "https://lambdasz.github.io/Aerial-Analytics-Platform/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "aerial-analytics-platform.app"

  zap trash: [
    "~/Library/Application Support/com.lambdasz.aerial-analytics-platform",
    "~/Library/Caches/com.lambdasz.aerial-analytics-platform",
    "~/Library/Preferences/com.lambdasz.aerial-analytics-platform.plist",
    "~/Library/Saved Application State/com.lambdasz.aerial-analytics-platform.savedState",
    "~/Library/WebKit/com.lambdasz.aerial-analytics-platform",
  ]

  caveats <<~EOS
    #{token} is not notarized by Apple. On first launch macOS blocks it:
    open System Settings > Privacy & Security and choose "Open Anyway".
  EOS
end
