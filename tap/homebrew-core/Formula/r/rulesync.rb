class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-43.20.1.tgz"
  sha256 "818aa2f19072433161440b7d30e727e6fcc212465555f23aedbe2e678a669b9b"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "005278d3a9bb8dbf7f77e503f244562749df839d5c1af4d89af9a15e7e3252f9"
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
