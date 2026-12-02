class Oxfmt < Formula
  desc "High-performance formatting tool for JavaScript and TypeScript"
  homepage "https://oxc.rs/"
  url "https://registry.npmjs.org/oxfmt/-/oxfmt-0.81.0.tgz"
  sha256 "3ccd84cfc53c5769bed9c6bf6bf85276d1d04750ad736da8b452b2c12c898142"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "32f53d0673c11a43ba181fdb0f6d2dd3c2ca586400e3d28935e8edbb603cd11b"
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
