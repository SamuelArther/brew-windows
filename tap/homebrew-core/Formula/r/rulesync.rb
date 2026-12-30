class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-57.0.0.tgz"
  sha256 "71db994fb19e4be0ce0422dcc034b379a2f3f3ee506f3704812cd5e023dc2c7f"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "9e31482b1208f4af2e54255cce23ccbde04aaa63fdc08ead419e14a63ccaa836"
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
