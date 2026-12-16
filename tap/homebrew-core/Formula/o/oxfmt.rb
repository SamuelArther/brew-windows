class Oxfmt < Formula
  desc "High-performance formatting tool for JavaScript and TypeScript"
  homepage "https://oxc.rs/"
  url "https://registry.npmjs.org/oxfmt/-/oxfmt-0.83.0.tgz"
  sha256 "382e44aa0bda4a43bad05cde8cc70fa0a1277059571327437ccaa40624bea533"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "8a4a0669ec5218bedf7073d624ec899f980ac32f3fe870dd21c7d3ed65900045"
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
