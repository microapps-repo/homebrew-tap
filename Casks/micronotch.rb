cask "micronotch" do
  version "1.2.4,1001075"
  sha256 "d129f07bfdac73f1727cdd471746eeb3345ac4a10b35534b446ae1ef7387b6bc"

  url "https://downloads.micronotch.app/releases/MicroNotch-#{version.csv.first}-build#{version.csv.second}.dmg"
  name "MicroNotch"
  desc "Utilities and activity controls for the MacBook notch"
  homepage "https://micronotch.app/"

  livecheck do
    url "https://micronotch.app/download?format=json"
    strategy :json do |json|
      version, build = json.values_at("version", "build")
      next if version.blank? || build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "MicroNotch.app"
end
