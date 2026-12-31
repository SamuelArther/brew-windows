class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.21.1.tgz"
  sha256 "e13fa457876399a5c05a00cf4782cef2f38a0eccf311fcaf2b5a9fc4f3e972b7"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "eca4a6c56b4c6660386e7c563eacc4320d778b69dae041274b5b4e88375c818c"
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
