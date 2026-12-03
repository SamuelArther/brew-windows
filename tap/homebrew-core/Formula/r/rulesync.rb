class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-43.18.1.tgz"
  sha256 "65cfcc27e504ccbd7609ab5813e9ce2448d3618a0e5e12b07169d1c7fb6930c7"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e8c20df2b7c96c4dfa8f98219843e867e06dedfc0248d1dc75dd42deec307b7f"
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
