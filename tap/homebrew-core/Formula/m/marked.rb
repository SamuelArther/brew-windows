class Marked < Formula
  desc "Markdown parser and compiler built for speed"
  homepage "https://marked.js.org/"
  url "https://registry.npmjs.org/marked/-/marked-18.4.4.tgz"
  sha256 "b898c1a4e6ffe46070b9ce2463947c11fa1a0d6c7b4fd532be280fa909cef3d1"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "6186fa7bc55f9f13f0d61956f862ccd440db603d0f77661f8c98c83586da0c00"
  end

  depends_on "node"

  deny_network_access!

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal "<p>hello <em>world</em></p>", shell_output("#{bin}/marked -s 'hello *world*'").strip
  end
end
