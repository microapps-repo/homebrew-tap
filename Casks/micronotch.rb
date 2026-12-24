cask "micronotch" do
  version "2.0.2,1001103"
  sha256 "a76678f28a2fdf62f4726d631fcfa9e43432bfa7ae8e868cee97f27765801eee"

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
