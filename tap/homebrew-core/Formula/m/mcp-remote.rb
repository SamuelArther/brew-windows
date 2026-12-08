class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.18.0.tgz"
  sha256 "8cd3aa9b167d29a5d92a468d36645094d470cfbf18126abae58b5f106d37d695"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "6b57cb0684fd276de16508369bb194f898143cee9a56390b9787b71cdb58a709"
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
