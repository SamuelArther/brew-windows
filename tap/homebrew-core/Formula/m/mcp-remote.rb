class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.20.0.tgz"
  sha256 "39f1151fbd16ae47ee0f9fe7ecbd68d75b6d0938c43ad0d33b1a981d5d8502bf"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "9d1241192ffd258b065fdd7de65ad0ee29696441abe70da9db1747685a80d20d"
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
