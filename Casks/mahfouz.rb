cask "mahfouz" do
  version "0.33.0"
  sha256 "f2d697e0609243b5b788279a2cadaa7aec0cb6aa7927de89287aa09ac724c57b"

  url "https://github.com/mahfouz-app/homebrew-tap/releases/download/mahfouz-v0.33.0/Mahfouz_#{version}_aarch64.dmg"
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