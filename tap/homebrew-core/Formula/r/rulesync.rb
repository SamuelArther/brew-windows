class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-43.17.0.tgz"
  sha256 "56e6db4e1d094e08d9008469537075fca124bbe3972597798fffebe97ec998b2"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "5b76db69535e0d9296d300fde172a781d35134d71db8fe5534cc807df53bbe3d"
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
