class Context7Mcp < Formula
  desc "Up-to-date code documentation for LLMs and AI code editors"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.15.tgz"
  sha256 "0ae32260c90f1364e6f718b8759b2ca97f7cfcd48e5a735995d76804782fcd22"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "d511c6b1f28d74795976f77271691e6d894ea0e5a34d8434a9eb28ff1a239cc3"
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
