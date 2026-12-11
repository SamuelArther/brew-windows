class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-45.0.0.tgz"
  sha256 "3015d38b328a41a76ab47814e33e8e49870221fcf59bcf1e59ecfd19e3085634"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "13335b2ae23b2081f0641a39e0f009cc0876bc85d8788977445fd707adb784d7"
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
