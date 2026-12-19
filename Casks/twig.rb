cask "twig" do
  arch arm: "aarch64", intel: "x86_64"

  version "3.3.0"
  sha256 arm:   "98275ac36f5d78272aaa104fcb0030ee358ac1e36d49bf3ce473105da6e94be9",
         intel: "6459b2c6d9a2e84c1d1be7be80c22e4319f4472ad3960b8bd8257c3eddda078f"

  url "https://github.com/workdone0/twig/releases/download/v#{version}/twig-#{arch}-apple-darwin.tar.gz"
  name "twig"
  desc "Terminal-based JSON & YAML viewer (TUI)"
  homepage "https://twig.wtf/"

  binary "twig"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-d", "com.apple.quarantine", "{{staged_path}}/twig"]
  end
end
