class Ctx7 < Formula
  desc "Manage AI coding skills and documentation context"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/ctx7/-/ctx7-0.13.6.tgz"
  sha256 "1521dbbf8265d3fa1a6a84c432862be0c9b9c485854a1efe8308a00c3352abdf"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "24bae71accf891fd4925ba308cc4a79ddf34c72aeeb1cb4031902940251567cc"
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
