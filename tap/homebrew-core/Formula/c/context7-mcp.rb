class Context7Mcp < Formula
  desc "Up-to-date code documentation for LLMs and AI code editors"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.7.tgz"
  sha256 "2cc7367ccf782a0054eb344d9b523fe080092b0237d59c2fb7fec53741d47214"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "0c08a39c6ede64b616c4bd23c1e35386dbd09dee27d05cc6142071cd1dc46645"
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
