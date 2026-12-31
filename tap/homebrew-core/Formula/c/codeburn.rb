class Codeburn < Formula
  desc "See where your AI coding tokens go - by task, tool, model, and project"
  homepage "https://codeburn.app/"
  url "https://registry.npmjs.org/codeburn/-/codeburn-0.10.1.tgz"
  sha256 "2790731c438da88430bd931ff91cc0599da5858e25458309ec856ead5c78aa12"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "a1296ff427bb6b27ee4b3d20853a24470f8701b77105d5dc4816d19a163fcd34"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]

    # Build an `:all` bottle
    inreplace libexec.glob("lib/node_modules/codeburn/dist/main.js{,.map}"), "/opt/homebrew", HOMEBREW_PREFIX
  end

  test do
    output = shell_output("#{bin}/codeburn report --period today --format json")
    assert_match "\"generated\"", output
    assert_match "\"period\":", output
    assert_match "\"overview\"", output
  end
end
