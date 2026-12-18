class Context7Mcp < Formula
  desc "Up-to-date code documentation for LLMs and AI code editors"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.14.tgz"
  sha256 "5e6a33a996f184fcfa7859c9de3c73e26d8c719140a907e1bba47ab0dca2984b"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "0e7d49d068bcb9763df9b9e6ba8f52714a48391ded2f2c71ca3fddea808aef41"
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
