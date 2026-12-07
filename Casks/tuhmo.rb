cask "tuhmo" do
  version "0.1.10"
  sha256 "8629fc56440cfed0be622e5f90f05a29310846841abfc8a3d59becd795364710"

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
