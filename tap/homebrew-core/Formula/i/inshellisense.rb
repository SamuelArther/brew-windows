class Inshellisense < Formula
  desc "IDE style command-line auto complete"
  homepage "https://github.com/microsoft/inshellisense"
  url "https://registry.npmjs.org/@microsoft/inshellisense/-/inshellisense-0.1.3.tgz"
  sha256 "d76e23da9f489517fbf4a51e51ed910b24366a9b81dcdcf179589efd4cb1c855"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "463f014ba1c48f4a0f8f17bfcd7e0542c88ac51483cf775d9274419fa0a35a96"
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
