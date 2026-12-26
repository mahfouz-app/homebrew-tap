cask "mahfouz" do
  version "0.34.0"
  sha256 "baaf3d6fab63f1b820912ee828dd62b33b7d7e339557a6cc96da8e86afb0a193"

  url "https://github.com/mahfouz-app/homebrew-tap/releases/download/mahfouz-v0.34.0/Mahfouz_#{version}_aarch64.dmg"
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