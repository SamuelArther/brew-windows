class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.21.4.tgz"
  sha256 "e699a9f1002a42680019236850fbd5a408f30c0f8734fb0440ab98ec28e070bf"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "f960ca6d7c6a1f47b7221c4f5b1892f9a2f418b01c94d92aaf042d4769febea0"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "Using transport strategy: http-first",
      shell_output("#{bin}/mcp-remote https://mcp.example.com/mcp 2>&1", 1)
  end
end
