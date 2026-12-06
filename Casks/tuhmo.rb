cask "tuhmo" do
  version "0.1.9"
  sha256 "9e2bd469a71925c32cc1a033307c7bed36158c0c715cb50a05c496cd19066b0a"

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
