cask "tuhmo" do
  version "0.1.8"
  sha256 "89fe0a18c64d71e48d65b31573aa46deeac2d09fc2bf83351e76f2641480d797"

  url "https://download.tuhmo.com/releases/#{version}/Tuhmo-#{version}-mac.dmg"
  name "Tuhmo"
  desc "Clients, projects, tasks, documents and invoices in one workspace"
  homepage "https://tuhmo.com/"

  livecheck do
    url "https://download.tuhmo.com/latest/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tuhmo.app"

  zap trash: [
    "~/Library/Application Support/Tuhmo",
    "~/Library/Caches/com.tuhmo.desktop",
    "~/Library/Caches/com.tuhmo.desktop.ShipIt",
    "~/Library/Caches/tuhmo-desktop-updater",
    "~/Library/Preferences/com.tuhmo.desktop.plist",
  ]
end
