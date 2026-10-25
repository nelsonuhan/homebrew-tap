cask "openrscad" do
  version "0.14.2"
  sha256 "542638e56e73024db2773786c1d21527430521304ed46ce445d11ed7c1f33ee0"

  url "https://github.com/matthova/openrscad/releases/download/v#{version}/OpenRSCAD_#{version}_aarch64.dmg",
      verified: "github.com/matthova/openrscad/"
  name "OpenRSCAD"
  desc "OpenSCAD-compatible 3D modeller written in Rust"
  homepage "https://openrscad.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64

  app "OpenRSCAD.app"

  zap trash: [
    "~/Library/Application Support/cad.openrscad.desktop",
    "~/Library/Caches/cad.openrscad.desktop",
    "~/Library/Saved Application State/cad.openrscad.desktop.savedState",
    "~/Library/WebKit/cad.openrscad.desktop",
  ]
end
