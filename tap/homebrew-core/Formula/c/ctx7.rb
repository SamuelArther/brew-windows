class Ctx7 < Formula
  desc "Manage AI coding skills and documentation context"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/ctx7/-/ctx7-0.13.3.tgz"
  sha256 "05b0048cae23628176df37807dfd86d3155673792f2d0e943c2a8150df6ab045"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "38efc4322e86ab6041800630ac8a412df2373e46fa49f7bd157e5961fa9b5fea"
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
