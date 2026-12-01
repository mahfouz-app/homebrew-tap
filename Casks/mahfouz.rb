cask "mahfouz" do
  version "0.32.0"
  sha256 "35c8e4ee8d933990998359ae0cf18ea91df1cd2d2ee7386d9a14c2636399c93b"

  url "https://github.com/mahfouz-app/homebrew-tap/releases/download/mahfouz-v0.32.0/Mahfouz_#{version}_aarch64.dmg"
  name "Mahfouz"
  desc "Cross-platform Markdown PKM"
  homepage "https://mahfouz.app"

  depends_on macos: :monterey
  depends_on arch: :arm64

  # The app updates itself in place (tauri-plugin-updater), so
  # brew upgrade leaves it alone unless run with --greedy.
  auto_updates true

  app "Mahfouz.app"

  zap trash: [
    "~/Library/Application Support/app.mahfouz",
    "~/Library/Preferences/app.mahfouz.plist",
  ]
end