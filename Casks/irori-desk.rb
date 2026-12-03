cask "irori-desk" do
  version "1.1.0"
  sha256 "d46b618c6633ada9883a9745c21ba9b9670ae0048388b4bddfd4853e9ff9ef39"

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
