class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.19.1.tgz"
  sha256 "da90bb898bcc7a8cc965b7cd16f360cfdbd2a8902de5ab94624416b28ea7abdd"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "728f5a01ab84b46c4e67cb637db06adb722631ebda6e1a2d5ecb29413181c3ac"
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
