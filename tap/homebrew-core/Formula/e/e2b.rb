class E2b < Formula
  desc "CLI to manage E2B sandboxes and templates"
  homepage "https://e2b.dev"
  url "https://registry.npmjs.org/@e2b/cli/-/cli-2.26.2.tgz"
  sha256 "7602f1c84f675ddbd211d601865054f04f5afefb670416068b91bcf008712a76"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e84ea3913f78f923e16e01461ab91b2cab0bf5bb8ac661ce5d518ff84041d8e7"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/e2b --version")
    assert_match "Not logged in", shell_output("#{bin}/e2b auth info")
  end
end
