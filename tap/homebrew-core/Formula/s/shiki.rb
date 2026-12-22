class Shiki < Formula
  desc "Beautiful yet powerful syntax highlighter"
  homepage "https://shiki.style/"
  url "https://registry.npmjs.org/@shikijs/cli/-/cli-4.7.0.tgz"
  sha256 "fc66e47210f6878fc47769ca353a78f3e202b91c1fa2e3d05952c0f4079ddb50"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "0a072f2fba58a066ee1a8044e769e6431fbf10b84a084800f695d8905204e900"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shiki --version")

    (testpath/"test.txt").write <<~TXT
      Hello, world!
    TXT

    assert_match "Hello, world!", shell_output("#{bin}/shiki #{testpath}/test.txt")
  end
end
