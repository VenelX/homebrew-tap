cask "venelx" do
  version "0.2.0-beta.38"
  sha256 "d66a8561cb5068c8688f53b6b28123749e0a03db57fffa5cfe78fc757a648bee"

  url "https://github.com/VenelX/homebrew-tap/releases/download/v#{version}/VenelX-Studio-#{version}.dmg"
  name "VenelX Studio"
  desc "Build, test and release iOS and Android apps from your own computer"
  homepage "https://www.venelx.com/"

  livecheck do
    url "https://studio.venelx.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "VenelX Studio.app"

  # The engine is a per-user LaunchAgent the app writes and restarts itself (see the app's EngineAgent). Stop only
  # that user agent here: `launchctl:` would also look in the system domain and ask for a password.
  uninstall quit:   "com.venelx.studio",
            script: {
              executable:   "/bin/launchctl",
              args:         ["bootout", "gui/#{Process.uid}/com.venelx.studio.engine"],
              must_succeed: false,
            },
            trash:  "~/Library/LaunchAgents/com.venelx.studio.engine.plist"

  zap trash: [
    "~/Library/Application Support/VenelX Studio",
    "~/Library/Caches/com.venelx.studio",
    "~/Library/HTTPStorages/com.venelx.studio",
    "~/Library/Preferences/com.venelx.studio.plist",
  ]
end
