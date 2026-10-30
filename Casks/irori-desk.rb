cask "irori-desk" do
  version "1.0.0"
  sha256 "55fc6be84fdfe5bf8726504e24aaafba6fca23f212bf43423ec118aae4ac3b06"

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
