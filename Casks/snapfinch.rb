cask "snapfinch" do
  version "1.12.4"
  sha256 "50e9425402bdecfbb55a7fd940da55f8d7b097dbe4845b9e95e152e93ee5357a"

  url "https://github.com/beemer2015/Snapfinch-releases/releases/download/v#{version}/Snapfinch-#{version}.zip"
  name "Snapfinch"
  desc "Screenshot and screen recording app"
  homepage "https://github.com/beemer2015/Snapfinch-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Snapfinch.app"

  # Your captures are in ~/Library/Application Support/Snapfinch and stay.
  zap trash: [
    "~/Library/Caches/app.snapfinch.Snapfinch",
    "~/Library/HTTPStorages/app.snapfinch.Snapfinch",
    "~/Library/Preferences/app.snapfinch.Snapfinch.plist",
    "~/Library/Saved Application State/app.snapfinch.Snapfinch.savedState",
  ]

  caveats <<~EOS
    Snapfinch is not registered with Apple, so macOS stops it the first time.
    Open it once and click Done. Then go to System Settings > Privacy & Security,
    scroll down and click Open Anyway.
  EOS
end
