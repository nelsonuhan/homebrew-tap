cask "extendfs" do
  version "1.2.2"
  sha256 "7d56d7d590d85580ee9428b9708490307970110f8836530a17f83ea986d083b7"

  url "https://github.com/kthchew/ExtendFS/releases/download/v#{version}/ExtendFS.app.zip"
  name "ExtendFS"
  desc "Read-only ext2, ext3, and ext4 file system driver using FSKit"
  homepage "https://github.com/kthchew/ExtendFS"

  livecheck do
    url :url
    strategy :github_latest
  end

  # `depends_on macos:` only supports major versions, but the app requires 15.6.
  if MacOS.full_version < "15.6"
    disable! date: "2026-12-19", because: "requires macOS 15.6 or later"
  end

  depends_on macos: :sequoia

  app "ExtendFS.app"

  uninstall quit: "com.kpchew.ExtendFS"

  zap trash: [
    "~/Library/Containers/com.kpchew.ExtendFS",
    "~/Library/Containers/com.kpchew.ExtendFS.ext4Extension",
  ]
end
