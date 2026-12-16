class Inshellisense < Formula
  desc "IDE style command-line auto complete"
  homepage "https://github.com/microsoft/inshellisense"
  url "https://registry.npmjs.org/@microsoft/inshellisense/-/inshellisense-0.1.2.tgz"
  sha256 "9864581bbdeeb25e8463790bcb2267ac91c315974f841a115ffb531602cf12b5"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "68569cde9e3768277e302711a59142c2842d9fd3c150340acda837dd9628ec84"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "inshellisense session", shell_output("#{bin}/is --check")
  end
end
