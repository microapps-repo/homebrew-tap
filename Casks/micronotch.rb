cask "micronotch" do
  version "1.2.4,1001073"
  sha256 "1d490bd0c3615cfb29f37a0260ea9cb7a651d01515aaccccb2be9a5bda36ce0c"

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
