cask "swapr-trans" do
  version "1.0.8"
  sha256 "62d16d8ff5e8875036f0afc0e79e64874f54df95a40f88f841dd239e4dc60bc3"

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
