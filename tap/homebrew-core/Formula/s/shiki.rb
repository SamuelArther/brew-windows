class Shiki < Formula
  desc "Beautiful yet powerful syntax highlighter"
  homepage "https://shiki.style/"
  url "https://registry.npmjs.org/@shikijs/cli/-/cli-4.6.1.tgz"
  sha256 "8dc59f6020c546efd412eb2f4935245386ec7b9547aa888a570dd1782caf31f5"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "7510f7c027a82b26266b5e1fe984610363870659bba59a53cf63b406b704de80"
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
