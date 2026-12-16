class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-49.0.0.tgz"
  sha256 "e4cc1e0e0e9a0b325c0581954c05a7cf62ee8d763fe89ba550b426ccfede596d"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "61815a7368f7274a29ecd8f06d4c818e2ce8adecb5ac8f8c6b2e426c14a67689"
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
