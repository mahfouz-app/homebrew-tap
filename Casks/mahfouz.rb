cask "mahfouz" do
  version "0.35.0"
  sha256 "b1b7df8ee53d1240e487dfe686f26089cb62b2e9fc471e626aed98bde45fb7b5"

  url "https://github.com/mahfouz-app/homebrew-tap/releases/download/mahfouz-v0.35.0/Mahfouz_#{version}_aarch64.dmg"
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