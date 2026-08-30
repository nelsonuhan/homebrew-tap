cask "imark" do
  version "0.4.1"
  sha256 "1f9ac6a56ac0e5e641550d552a73cc9a4d83b4ebfae0319ef56651a717e9913a"

  url "https://github.com/nelsonuhan/imark/releases/download/v#{version}/imark-#{version}.dmg"
  name "imark"
  desc "Native Markdown reader for macOS"
  homepage "https://github.com/nelsonuhan/imark"

  depends_on macos: :sonoma

  app "imark.app"

  zap trash: [
    "~/Library/Preferences/pt.miguelsilva.imark.plist",
  ]
end
