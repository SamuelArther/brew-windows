class Ctx7 < Formula
  desc "Manage AI coding skills and documentation context"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/ctx7/-/ctx7-0.13.2.tgz"
  sha256 "7975e22c376b5ec93e1ae044025f198304687a75ac8eec7a53c74b2da8e44428"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "bea7d9918d3fb1fdbfe5c395ee93ea9d14309c68eaec9180d038f2d69ae78dcc"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctx7 --version")
    assert_match "Not logged in", shell_output("#{bin}/ctx7 whoami")
    system bin/"ctx7", "library", "react", "hooks"
  end
end
