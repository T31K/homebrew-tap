cask "sightstone" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/T31K/sightstone/releases/download/v#{version}/Sightstone-#{version}.zip"
  name "Sightstone"
  desc "Menu bar app for League of Legends esports schedules"
  homepage "https://github.com/T31K/sightstone"

  livecheck do
    url "https://github.com/T31K/sightstone/releases/latest"
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Sightstone.app"

  zap trash: [
    "~/Library/Preferences/gg.sightstone.app.plist",
    "~/Library/Caches/gg.sightstone.app",
  ]
end
