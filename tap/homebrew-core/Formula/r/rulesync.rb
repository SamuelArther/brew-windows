class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-51.0.0.tgz"
  sha256 "e1769193d3b66b86222fd394164507e09265fff856f76a6158258f8bcf78b717"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "9c8eb1b608d5e0adb5c003174bb516ba11a678f873efc76b6a3e73641b889268"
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
