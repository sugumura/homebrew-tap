cask "irori-desk" do
  version "0.6.0"
  sha256 "c4a0d03ea7ef47e939c3769a322cadf601fd989ab2ccf91123d437da551a8266"

  url "https://github.com/sugumura/IroriDesk/releases/download/v#{version}/IroriDesk_#{version}_universal.dmg"
  name "Irori Desk"
  desc "Read-only desktop client for Cloud Firestore and Firebase Authentication"
  homepage "https://github.com/sugumura/IroriDesk"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself, so brew upgrade leaves it alone
  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Irori Desk.app"

  zap trash: [
    "~/Library/Application Support/dev.sugumura.iroridesk",
    "~/Library/Caches/dev.sugumura.iroridesk",
    "~/Library/WebKit/dev.sugumura.iroridesk",
  ]
end
