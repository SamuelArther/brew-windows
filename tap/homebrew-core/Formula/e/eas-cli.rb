class EasCli < Formula
  desc "Command-line tool for working with Expo Application Services"
  homepage "https://docs.expo.dev/eas/"
  url "https://registry.npmjs.org/eas-cli/-/eas-cli-28.1.1.tgz"
  sha256 "0ff835b6234d8110ef4798823a06db3f3655a312a97be42361bfdd3bf500f0c6"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "4205fa0c091b602b8db31c0b6401ecf9e881d31194674b31532d0f3d49546952"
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
