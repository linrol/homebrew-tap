cask "swapr-trans" do
  version "1.0.7"
  sha256 "4b510600bbefcb543d94330c85c79561ecef601fa89885cc2839c90da492052c"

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
