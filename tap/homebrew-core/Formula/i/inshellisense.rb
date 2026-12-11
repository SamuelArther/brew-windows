class Inshellisense < Formula
  desc "IDE style command-line auto complete"
  homepage "https://github.com/microsoft/inshellisense"
  url "https://registry.npmjs.org/@microsoft/inshellisense/-/inshellisense-0.1.1.tgz"
  sha256 "31ba5fde034a7540fc80b6ed83bc07be87d36808f59118bde1759f87eac3913b"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "fc04a2ac4b29d5da07f47740797e5c3af731fe7682a7721e2ca13bb121ab01e1"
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
