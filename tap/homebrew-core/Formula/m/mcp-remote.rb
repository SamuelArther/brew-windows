class McpRemote < Formula
  desc "Remote proxy for Model Context Protocol with OAuth support"
  homepage "https://github.com/geelen/mcp-remote"
  url "https://registry.npmjs.org/mcp-remote/-/mcp-remote-0.18.3.tgz"
  sha256 "3896176c253f8c6e9b7651ad0b39efc17782baa7927ff73e1b19a29dd8dbcffe"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "c520f39bf66f9eec6291090ec84a269244c19701faeefa037064f7d045826f4d"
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
