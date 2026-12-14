cask "rex-app@snapshot" do
  version "1.0.1,2411"
  sha256 "786ee7a10acf1467121ea383a405516b9d66e9b31d0e14bd3ab8f717fdfecfce"

  url "https://blob.superlogical.com/public/rex-app/snapshot/Rex-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Rex"
  desc "Terminal multiplexer with persistent sessions"
  homepage "https://www.superlogical.com/rex"

  livecheck do
    url "https://dl.superlogical.com/public/rex-app/snapshot/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  conflicts_with cask: "rex-app"
  depends_on macos: :sequoia

  app "Rex.app"
  binary "#{appdir}/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex"
  generate_completions_from_executable "#{HOMEBREW_PREFIX}/bin/rex", "completion"

  uninstall launchctl: "com.superlogical.rex.server.*",
            quit:      "com.superlogical.rex"

  zap trash: [
    "~/.config/rex",
    "~/Library/Application Support/com.superlogical.rex",
    "~/Library/Application Support/rex",
    "~/Library/Caches/com.superlogical.rex",
    "~/Library/HTTPStorages/com.superlogical.rex",
    "~/Library/Preferences/com.superlogical.rex.plist",
  ]
end
