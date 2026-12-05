class Context7Mcp < Formula
  desc "Up-to-date code documentation for LLMs and AI code editors"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.4.tgz"
  sha256 "6de32f5f631b17b687f7efde86e25ef0cd06493dafbb5d7ee244eca9134232df"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "4755a26e0e16936f190116a824a4d62eea4d05602d0c12c28fdfdf739d249938"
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
