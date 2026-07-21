cask "rootshell" do
  version "1.0.9,124"
  sha256 "a0b930e29d21503b6cf4e1c4892b99ccfa72c8ca9cfa67550219d7b9e88e0cfd"

  url "https://beta.rootshell.com/downloads/rootshell-macos-#{version.csv.first}-#{version.csv.second}.tar.xz"
  name "rootshell"
  desc "Metal-accelerated terminal emulator with SSH, Kubernetes, and cloud support"
  homepage "https://beta.rootshell.com/"

  livecheck do
    url "https://beta.rootshell.com/downloads/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "rootshell.app"
end
