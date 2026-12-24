class Shiki < Formula
  desc "Beautiful yet powerful syntax highlighter"
  homepage "https://shiki.style/"
  url "https://registry.npmjs.org/@shikijs/cli/-/cli-4.8.2.tgz"
  sha256 "e44159b99e434e88f5c18c9bb370f4afdfbe6fe535544b40898da8b5cf6070bf"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "854f1c99d70751003c9d27fd9d41d9ce52c8d360e80352d4cf57c397bf9c773f"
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
