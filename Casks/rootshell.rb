cask "rootshell" do
  version "1.0.17,184"
  sha256 "94de33ddacb9a530e27d6c6386adb2c1dcf2cc8acd5334493cd1bacc19c005a4"

  url "https://www.rootshell.com/downloads/rootshell-macos-#{version.csv.first}-#{version.csv.second}.tar.xz"
  name "rootshell"
  desc "Metal-accelerated terminal emulator with SSH, Kubernetes, and cloud support"
  homepage "https://www.rootshell.com/"

  livecheck do
    url "https://www.rootshell.com/downloads/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "rootshell.app"
end
