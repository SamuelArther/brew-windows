class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.19.0.tgz"
  sha256 "438d2287ac305c2fc80e48b6ec8c34932d5539f5c44de1d43c8c93e50f95d585"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "55de37dbbe813751dc87f5543ee124ed7ab106a92754a3bbaa3b74e698ef0c51"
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
