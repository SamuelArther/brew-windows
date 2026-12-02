class Marked < Formula
  desc "Markdown parser and compiler built for speed"
  homepage "https://marked.js.org/"
  url "https://registry.npmjs.org/marked/-/marked-18.4.0.tgz"
  sha256 "884ef2bbccd03318b73667dfdf2fea215bd5b9017f6eaca07ed72f302a815cfd"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "1e0d8d8555291046051076d7946664e422be6318fc1e7f8bcec09843b3ec5936"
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
