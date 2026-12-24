class Quicktype < Formula
  desc "Generate types and converters from JSON, Schema, and GraphQL"
  homepage "https://app.quicktype.io"
  url "https://registry.npmjs.org/quicktype/-/quicktype-26.1.0.tgz"
  sha256 "e5746b19eff431f74984527feda03d6a098fff5ef958147830b0bdd173d84768"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "a741bb27590ca88a7de36089b2559df03b6e86900e202b5e9f7ca9108f609b5b"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"sample.json").write <<~JSON
      {
        "i": [0, 1],
        "s": "quicktype"
      }
    JSON
    output = shell_output("#{bin}/quicktype --lang typescript --src sample.json")
    assert_match "i: number[];", output
    assert_match "s: string;", output
  end
end
