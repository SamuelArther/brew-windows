class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-56.0.1.tgz"
  sha256 "2b2a54c7dc8a0fbdaa9065a4ce0f11f2fbab598894327554ef6b4fb938ec9467"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e247d19f0d46854a227952f480dafef82446789c5eea990db3eec4247bd9807c"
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
