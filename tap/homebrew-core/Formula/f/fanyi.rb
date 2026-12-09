class Fanyi < Formula
  desc "Chinese and English translate tool in your command-line"
  homepage "https://github.com/afc163/fanyi"
  url "https://registry.npmjs.org/fanyi/-/fanyi-11.0.0.tgz"
  sha256 "7893ae87298c3731ea4a846e0c766db698c709d9b13d20f16bb8177e8d1c7100"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "31e6542a9212497223a6b9882dfc1bc2e910d3bdb180e38e6263139f1d5cbb2b"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match ".fanyirc", shell_output("#{bin}/fanyi config list ")
    assert_match version.to_s, shell_output("#{bin}/fanyi --version")
  end
end
