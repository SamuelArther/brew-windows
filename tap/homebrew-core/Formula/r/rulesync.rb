class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-53.1.0.tgz"
  sha256 "1566e9a753cabe78da97cb952cf53a852248916817a195fd50c58a62fde7fc2e"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "3cded07944b38c6d0310510bbc8fc16cf310b1e8896a9979926f7c3ce810f7f1"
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
