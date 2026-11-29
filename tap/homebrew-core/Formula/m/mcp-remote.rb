class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.17.2.tgz"
  sha256 "13bc26baf203a87be0c839419ea226de34a41cdd8a01959a66d605f2b9e60f13"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "11ad23fdfe3677d8d58b1d2da9b04be7ca1dfd0527f209b2f47e34000de73ffa"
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
