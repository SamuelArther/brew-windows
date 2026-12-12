class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-46.0.0.tgz"
  sha256 "f5ae4794e31b9d667508ed742df4410afce5792e767873b7fc7b6cfbfea48e7a"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e0d5a2d2aa5ef60270cc5a551585b842a9092c70ea60324170ac95ada8360329"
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
