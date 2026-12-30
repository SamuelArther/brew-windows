class Marked < Formula
  desc "Markdown parser and compiler built for speed"
  homepage "https://marked.js.org/"
  url "https://registry.npmjs.org/marked/-/marked-18.4.5.tgz"
  sha256 "7db5d969e99905b55ca9e87144889738676cfc248e83b59423978bcb0713c0ee"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "1c579adea3ff0cbb4526905edb137d31e6ecd8f182c80b821dcc4c57773c3188"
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
