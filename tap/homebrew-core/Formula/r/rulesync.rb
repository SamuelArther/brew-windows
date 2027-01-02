class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-60.0.1.tgz"
  sha256 "f08068a8a3e2ffe31d3ffa5956c94c1019fa65fe3ac22c9e1134c3714238c36d"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "53cec4df5b1d538e7f4580faf64648cbb426d8012193b99234a7bdc606c10183"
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
