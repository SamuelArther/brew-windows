class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-43.18.0.tgz"
  sha256 "c90ef8318d7159fe2c8ede91a79e52f591988bf4505e612dbbd7981ea6f7d364"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "9d2221c024fe43b93db27ff4c263ca6408a41c195ac16c888f154846c765e99d"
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
