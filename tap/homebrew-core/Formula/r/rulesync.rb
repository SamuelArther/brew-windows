class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-44.0.0.tgz"
  sha256 "467d12cb85bf665837520d1fb065e56eaf2e2a0eaf09883ad4722ce6c102d729"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "2c6f6e16fefc4b0fdec3ce1f508828168d86705189e89e475284fb51811f03af"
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
