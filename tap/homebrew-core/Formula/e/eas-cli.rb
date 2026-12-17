class EasCli < Formula
  desc "Command-line tool for working with Expo Application Services"
  homepage "https://docs.expo.dev/eas/"
  url "https://registry.npmjs.org/eas-cli/-/eas-cli-28.4.1.tgz"
  sha256 "1f7b0e05441738c5f85ec42863f030c7eaf2e173333c194b3c2723146a439a54"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "4c83fd4c957c665ba14bfa3290e8927c9319bb797ecdbc6d79edb3444059f0d8"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eas --version")
    assert_match "Run this command inside a project directory",
                 shell_output("#{bin}/eas diagnostics 2>&1", 1)
  end
end
