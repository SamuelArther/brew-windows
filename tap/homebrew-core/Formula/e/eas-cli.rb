class EasCli < Formula
  desc "Command-line tool for working with Expo Application Services"
  homepage "https://docs.expo.dev/eas/"
  url "https://registry.npmjs.org/eas-cli/-/eas-cli-28.3.1.tgz"
  sha256 "c0f229c7af0372a460956ba46d0bca6492e3268fb686988afc007b8bedfe2cfb"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "b5f3578721229ee99abafb6411723f151b2a16276bb18d5cc8409e204fa9e911"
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
