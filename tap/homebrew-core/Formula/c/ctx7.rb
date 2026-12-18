class Ctx7 < Formula
  desc "Manage AI coding skills and documentation context"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/ctx7/-/ctx7-0.13.5.tgz"
  sha256 "fba4b96468b5a1f778cb5e8e00abcacd4e80f1f828c1e36317163c2ba2ac86c9"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "73397848704f7d4c79b7aac52298aeb2e039b4085a9cb88c85191187b84138e1"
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
