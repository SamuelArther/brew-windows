class Inshellisense < Formula
  desc "IDE style command-line auto complete"
  homepage "https://github.com/microsoft/inshellisense"
  url "https://registry.npmjs.org/@microsoft/inshellisense/-/inshellisense-0.1.1.tgz"
  sha256 "31ba5fde034a7540fc80b6ed83bc07be87d36808f59118bde1759f87eac3913b"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "857c87b7f1e39e7bf02b5997ae645c3374af0f17bbb0c04b70117a89bf3fdeee"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "inshellisense session", shell_output("#{bin}/is --check")
  end
end
