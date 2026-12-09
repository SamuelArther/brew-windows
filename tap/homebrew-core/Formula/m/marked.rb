class Marked < Formula
  desc "Markdown parser and compiler built for speed"
  homepage "https://marked.js.org/"
  url "https://registry.npmjs.org/marked/-/marked-18.4.1.tgz"
  sha256 "1fff39e398ee8031cdb36acf7e9573885641553c69ffc60e40fc100924aeaad0"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "bb2154832ec1a2eae2138df066a45949898982424788a0d58b81d36fdf73b4c0"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal "<p>hello <em>world</em></p>", shell_output("#{bin}/marked -s 'hello *world*'").strip
  end
end
