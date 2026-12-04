cask "swapr-trans" do
  version "1.0.6"
  sha256 "2cb6ec6ef260369769e16405087ae3e158c9169c7f82a6085546d3378c1f8374"

  url "https://github.com/linrol/swapr-trans/releases/download/v#{version}/SwaprTrans-#{version}.dmg"
  name "SwaprTrans"
  desc "In-place text translation and rewrite tool for macOS"
  homepage "https://linrol.github.io/swapr-trans/"

  livecheck do
    url "https://github.com/linrol/swapr-trans/releases/latest/download/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SwaprTrans.app"

  zap trash: [
    "~/Library/Preferences/com.linrol.SwaprTrans.plist",
    "~/Library/Caches/com.linrol.SwaprTrans",
  ]
end
