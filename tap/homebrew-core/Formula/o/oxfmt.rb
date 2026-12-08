class Oxfmt < Formula
  desc "High-performance formatting tool for JavaScript and TypeScript"
  homepage "https://oxc.rs/"
  url "https://registry.npmjs.org/oxfmt/-/oxfmt-0.82.0.tgz"
  sha256 "234d4dc46ae015087d69b84e66ade0a0559ad1810b2198b569968b22a0bc6f5d"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "faa8b71c9991fd23198e606599dad4e6eaa2eaa4df717a68cb6fd853356be71c"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"test.js").write("const arr = [1,2];")
    system bin/"oxfmt", "test.js"
    assert_equal "const arr = [1, 2];\n", (testpath/"test.js").read
  end
end
