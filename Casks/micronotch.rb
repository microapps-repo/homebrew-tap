cask "micronotch" do
  version "2.0.0,1001101"
  sha256 "8a855cf86e30b04483eb7f930141c0bba4453e95383f8fe8d7df89897d807910"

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
