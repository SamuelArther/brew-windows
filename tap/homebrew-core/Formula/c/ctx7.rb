class Ctx7 < Formula
  desc "Manage AI coding skills and documentation context"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/ctx7/-/ctx7-0.13.7.tgz"
  sha256 "78e0c44aa7935c3a27065755e0d994b9066b00ac921950bfc2737c3594d31b40"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e50522e1fc40ea46cd66de03f51b74e6fe82d5122241e9e203e99ba48c95561a"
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
