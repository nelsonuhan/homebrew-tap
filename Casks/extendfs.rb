cask "extendfs" do
  version "1.2.0"
  sha256 "449fcbd4f16ed781c40b21a3585b780d54dc2d35557899626fd77c0296323364"

  url "https://github.com/kthchew/ExtendFS/releases/download/v#{version}/ExtendFS.app.zip",
      verified: "github.com/kthchew/ExtendFS/"
  name "ExtendFS"
  desc "Read-only ext2, ext3, and ext4 file system driver using FSKit"
  homepage "https://github.com/kthchew/ExtendFS"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "ExtendFS.app"

  uninstall quit: "com.kpchew.ExtendFS"

  zap trash: [
    "~/Library/Containers/com.kpchew.ExtendFS",
    "~/Library/Containers/com.kpchew.ExtendFS.ext4Extension",
  ]
end
