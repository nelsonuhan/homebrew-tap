cask "imark" do
  version "0.4.0"
  sha256 "f76ed585d46b38380aef5c853a109e880a6d20b8f0b595e04adf93943c6c4282"

  url "https://github.com/nelsonuhan/imark/releases/download/v#{version}/imark-#{version}.dmg"
  name "imark"
  desc "Native Markdown reader for macOS"
  homepage "https://github.com/nelsonuhan/imark"

  depends_on macos: ">= :sonoma"

  app "imark.app"

  zap trash: [
    "~/Library/Preferences/pt.miguelsilva.imark.plist",
  ]
end
