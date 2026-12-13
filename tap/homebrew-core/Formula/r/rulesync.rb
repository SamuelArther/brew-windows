class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-47.0.0.tgz"
  sha256 "e7ce669b0bd2aa2637fe1f3ff7b5215b4b742bc7868bc6a8b9a1cfc177c7eaa7"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "56b608c253e1347b9742f3593d9268df42aae89a53593cdfc0bcedfa8ea71b82"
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
