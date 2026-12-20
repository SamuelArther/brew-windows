class Retire < Formula
  desc "Scanner detecting the use of JavaScript libraries with known vulnerabilities"
  homepage "https://retirejs.github.io/retire.js/"
  url "https://registry.npmjs.org/retire/-/retire-6.1.3.tgz"
  sha256 "4d4c57da4e6858cbe7052c67219e725f1b5be5771a5375b617fca7515998b969"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "d9e0f2273ea21440aa79d3941980196b9d8e1ab1349a3b06a13d8c4aad5d8a31"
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
