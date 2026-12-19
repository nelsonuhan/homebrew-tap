cask "omlx" do
  version "0.8.7"

  on_sequoia :or_older do
    sha256 "ea8a5a989fe841f5c47d120a8bcadce81491608c598dfd7fcad0a96922bb1320"

    url "https://github.com/jundot/omlx/releases/download/v#{version}/oMLX-#{version}-macos15-sequoia.dmg"
  end
  on_tahoe :or_newer do
    sha256 "61cf3c0fceaf49dd9e0c212b01eec222296379a932f7f8014a0f96d7fa3d6131"

    url "https://github.com/jundot/omlx/releases/download/v#{version}/oMLX-#{version}-macos26-27.dmg"
  end

  name "oMLX"
  desc "LLM inference server with continuous batching & SSD caching for Apple Silicon"
  homepage "https://omlx.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "oMLX.app"

  zap trash: [
    "~/Library/Application Support/app.omlx",
    "~/Library/Caches/app.omlx",
    "~/Library/Preferences/app.omlx.plist",
    "~/Library/Saved Application State/app.omlx.savedState",
  ]
end
