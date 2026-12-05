class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.17.4.tgz"
  sha256 "c471e54ccadf776bc633ea68c0bb7ead30623acff49b07c1e4f282069b119c16"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "a5cf48f263af19268f9cf889bffd95a8696a712ea2f04880030a970852c7bb0c"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "Using transport strategy: http-first",
      shell_output("#{bin}/mcp-remote https://mcp.example.com/mcp 2>&1", 1)
  end
end
