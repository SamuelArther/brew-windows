class Marked < Formula
  desc "Markdown parser and compiler built for speed"
  homepage "https://marked.js.org/"
  url "https://registry.npmjs.org/marked/-/marked-18.4.1.tgz"
  sha256 "1fff39e398ee8031cdb36acf7e9573885641553c69ffc60e40fc100924aeaad0"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "c7bef52e32dba045db53177e159db8cc8df3b6b6a63f855e68553f1dd73f7109"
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
