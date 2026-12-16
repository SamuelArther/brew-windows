class Marked < Formula
  desc "Markdown parser and compiler built for speed"
  homepage "https://marked.js.org/"
  url "https://registry.npmjs.org/marked/-/marked-18.4.2.tgz"
  sha256 "87595069257039c0e0930d33d33db2a85dc94fe90035d3ee177832425b99d9df"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "84c401754ae200b5b9d45529c4c7fc4b0c8b7da1ed0fde1488093e4058c756e6"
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
