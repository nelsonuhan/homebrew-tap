cask "omlx" do
  version "0.8.5"

  on_sequoia :or_older do
    sha256 "ff087eba871e4394dab2427b296c080e93c139c83cb438e8c7d861193b339e5b"

    url "https://github.com/jundot/omlx/releases/download/v#{version}/oMLX-#{version}-macos15-sequoia.dmg"
  end
  on_tahoe :or_newer do
    sha256 "fde2a188deaf4d80ba17a3c1d40723a05db0f90b07a33ddaa030c58d1bd49e39"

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
