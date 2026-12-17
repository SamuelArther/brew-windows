class Ctx7 < Formula
  desc "Manage AI coding skills and documentation context"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/ctx7/-/ctx7-0.13.4.tgz"
  sha256 "d8dc62a4e9d7ab2b6437715f5a1caeaa449e6d257a4841604a6e727c44cb9b67"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "73e667ec3909ae742d4c06b9b03875e03a8edd2b3b65c96cff75d483a8b1faaa"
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
