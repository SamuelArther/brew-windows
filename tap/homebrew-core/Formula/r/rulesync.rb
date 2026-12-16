class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-48.0.0.tgz"
  sha256 "8be57c325b9eb6123910397c5c2b8c950810c0f3e8c84cfc115efcd3f4cd0886"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "c75e15f4ddcf75de05514e77d05c454d21d6141d9ec24a5fd9ffad5162725204"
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
