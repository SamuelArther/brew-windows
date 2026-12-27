class Rulesync < Formula
  desc "Unified AI rules management CLI tool"
  homepage "https://github.com/dyoshikawa/rulesync"
  url "https://registry.npmjs.org/rulesync/-/rulesync-56.0.0.tgz"
  sha256 "bc7a7d7546e5f942b74adb8fe4fbbccb23ddf9ecb74cc913eb301b3444183c51"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "b85fc1b39255b8dc4ad4411e6d50ad7e662b22dbab129b92d328c1314955786d"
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
