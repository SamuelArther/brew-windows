class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.18.1.tgz"
  sha256 "d5530db54e8d69ac67cfe165851e84fb9bab2cb75b6208fa4e78c3d41e1ef025"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "ab6b43a67c2071217a7ac0b90e15301cb5608e8b61f0fec2ad5f4f5f666f3213"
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
