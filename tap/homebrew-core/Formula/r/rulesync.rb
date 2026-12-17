class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-50.0.0.tgz"
  sha256 "b5665761d1fe2bc3c8db2a7a7fa7fd571e3cd5f8196bbd9de5f2807cdc84b72e"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "fd384c2f8f12113408bc7ac083bdd8dd5485abad1c5f4a752e0d2af4d39045de"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rulesync --version")

    output = shell_output("#{bin}/rulesync init")
    assert_match "rulesync initialized successfully", output
    assert_match "Project overview and general development guidelines", (testpath/".rulesync/rules/overview.md").read
  end
end
