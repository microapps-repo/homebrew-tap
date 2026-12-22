cask "micronotch" do
  version "2.0.1,1001102"
  sha256 "aff1e1c42a56c2952a8857e150c76afe0302eb730fa6a71b1cbf139d9feacacf"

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
