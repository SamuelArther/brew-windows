class Context7Mcp < Formula
  desc "Up-to-date code documentation for LLMs and AI code editors"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.19.tgz"
  sha256 "9e994a0cea9abfa2e87c29353df5c4535fe5bc7e34ac2ce943d9650c01a6af12"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "a4fac8122f3839ad2e61c5313fae50bb2e278a30d7a7980448915b35decb287b"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    json = <<~JSON
      {"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26"}}
      {"jsonrpc":"2.0","id":2,"method":"tools/list"}
    JSON
    output = pipe_output(bin/"context7-mcp", json, 0)
    assert_match "resolve-library-id", output
  end
end
