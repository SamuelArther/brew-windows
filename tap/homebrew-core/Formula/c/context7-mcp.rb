class Context7Mcp < Formula
  desc "Up-to-date code documentation for LLMs and AI code editors"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/@upstash/context7-mcp/-/context7-mcp-4.9.20.tgz"
  sha256 "f1cff08d1eff17cd2cdf99f41445a77440f0a5321cb88193c703b2ab847d5d5a"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "55207375f2dedd4db533e037febfdfe1ab9fc5997d6ce034fcae8fad48ba52b8"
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
