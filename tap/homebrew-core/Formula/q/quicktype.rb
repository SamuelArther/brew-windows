class Quicktype < Formula
  desc "Generate types and converters from JSON, Schema, and GraphQL"
  homepage "https://app.quicktype.io"
  url "https://registry.npmjs.org/quicktype/-/quicktype-27.0.0.tgz"
  sha256 "34f8504f7e12bbc1f5068404b8bdf58d47d7418086b6b76ed26238f9740593a8"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "59a3ba5bda7f62faaf305462bc287ad59e44ca2f72a11405170eea7600fef81e"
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
