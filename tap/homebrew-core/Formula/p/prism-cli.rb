class PrismCli < Formula
  desc "Set of packages for API mocking and contract testing"
  homepage "https://stoplight.io/open-source/prism"
  url "https://registry.npmjs.org/@stoplight/prism-cli/-/prism-cli-5.16.0.tgz"
  sha256 "666ebea18de24d25766c6b0c6f8eaacb0f2fd1e695635d53dd78638c7fe25b89"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "4b0bd684ab8b1f13c895e651a336f32d9505fbc280c5f1824313f8aecc71ae27"
  end

  depends_on "node"

  allow_network_access! :test

  def fetch
    system "npm", "install", *std_npm_args(prefix: Dir.mktmpdir)
  end

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")

    # Remove optional fsevents (for chokidar) to make an all bottle.
    # This was default when scripts were run due to `node-gyp rebuild` failing
    rm_r libexec/"lib/node_modules/@stoplight/prism-cli/node_modules/fsevents" if OS.mac?
  end

  test do
    port = free_port
    with_test_process(
      bin/"prism", "mock", "--port", port.to_s,
      "https://raw.githubusercontent.com/OAI/OpenAPI-Specification/refs/tags/3.1.1/examples/v3.0/petstore.yaml"
    ) do
      system "curl", "--retry", "5", "--retry-connrefused", "http://127.0.0.1:#{port}/pets"

      assert_match version.to_s, shell_output("#{bin}/prism --version")
    end
  end
end
