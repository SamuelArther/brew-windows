class EasCli < Formula
  desc "Command-line tool for working with Expo Application Services"
  homepage "https://docs.expo.dev/eas/"
  url "https://registry.npmjs.org/eas-cli/-/eas-cli-28.2.0.tgz"
  sha256 "50a68624928b2bf3b393e4402457fa16becd24cc48cea1efeeb0ff51692633a1"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "18d49c7181036e3347956796fa9ee088d872f93ed51a42a5265d1417dcbb77fd"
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
