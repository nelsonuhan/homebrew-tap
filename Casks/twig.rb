cask "twig" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.0.0"
  sha256 arm:   "a245607d3b16f5bbb79b1a4d7a334b2eba9049731b75a6065d1a9fa4b1935688",
         intel: "4e78aee0957385f01fb0a5aa4e3b929747866ad5f1adbefe37a573b451f69ca7"

  url "https://github.com/workdone0/twig/releases/download/v#{version}/twig-#{arch}-apple-darwin.tar.gz"
  name "twig"
  desc "Terminal-based JSON & YAML viewer (TUI)"
  homepage "https://twig.wtf/"

  binary "twig"

  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-d", "com.apple.quarantine", "#{staged_path}/twig"],
                    sudo: false
  end
end
