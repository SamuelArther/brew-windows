class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-43.19.0.tgz"
  sha256 "c9580ac2e4b394fe96683041a7bae2fc157794722a1ecfbe9cf5c08b203910c1"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "67cc42c5a2986733797f07ce446d67d997481d2c6c84f2e5a11815e58805dd78"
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
