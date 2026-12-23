class Shiki < Formula
  desc "Beautiful yet powerful syntax highlighter"
  homepage "https://shiki.style/"
  url "https://registry.npmjs.org/@shikijs/cli/-/cli-4.8.1.tgz"
  sha256 "4a08636ffe2358d62af5cfe0240b6607300f6f8cc7e5edca99fa155e4b300f2a"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "236594bbee268d41d8fa57bea55e22e22c857a41d532173e074e327ea4d97309"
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
