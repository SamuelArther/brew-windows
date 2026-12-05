class EasCli < Formula
  desc "Command-line tool for working with Expo Application Services"
  homepage "https://docs.expo.dev/eas/"
  url "https://registry.npmjs.org/eas-cli/-/eas-cli-28.0.0.tgz"
  sha256 "9d372dc4c623360e6c2342653eef8327e8f7ee14dad497e504418d2e30198aa8"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "0ca9b721c14a3c7de8a1ba80fa097e3de43d62321e7f69a72cbb2788593d14d4"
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
