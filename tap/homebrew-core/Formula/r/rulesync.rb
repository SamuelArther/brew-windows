class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-43.20.0.tgz"
  sha256 "fa77c7ebfb01aba8b7ec3a0cfb29a96f6117887e0aa6d3f5e17d355b217fac4e"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "eb655ad1df876e9e17f7e83a346ec15135c1ef8af387cfb91f0923c03e232297"
  end

  depends_on "node"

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
