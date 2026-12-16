class Retire < Formula
  desc "Scanner detecting the use of JavaScript libraries with known vulnerabilities"
  homepage "https://retirejs.github.io/retire.js/"
  url "https://registry.npmjs.org/retire/-/retire-6.1.2.tgz"
  sha256 "5f386e2189098a7db476d460f6e5d5c83888cc97700bbda913cc7a632ed00d89"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "246c4328339c88001e7a7b6f951b2a1b14e4e34bfff1a480d92431a4f4447e25"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/retire --version")

    system "git", "clone", "https://github.com/appsecco/dvna.git"
    output = shell_output("#{bin}/retire --path dvna 2>&1", 13)
    assert_match(/jquery (\d+(?:\.\d+)+) has known vulnerabilities/, output)
  end
end
