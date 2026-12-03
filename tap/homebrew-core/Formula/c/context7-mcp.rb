class Context7Mcp < Formula
  desc "Up-to-date code documentation for LLMs and AI code editors"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.2.tgz"
  sha256 "b1a087bdb8b0a99c6870f1660c2c0005a46045bd9e6aeca1705e55b9d6721ff2"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "40cf15d492a968a2d0aa5a71639d99da60413124cd750bcb43d743eb347e6c2e"
  end

  depends_on "node"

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
