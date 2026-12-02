cask "micronotch" do
  version "1.2.3,1001071"
  sha256 "035f9f6e8380d83d3972c4ba893ca55d2d3886eb3ec922095221e525b1a2def4"

  url "https://downloads.micronotch.app/releases/MicroNotch-#{version.csv.first}.dmg"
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
