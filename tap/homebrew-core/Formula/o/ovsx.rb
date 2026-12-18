class Ovsx < Formula
  desc "Command-line interface for Eclipse Open VSX"
  homepage "https://www.npmjs.com/package/ovsx"
  url "https://registry.npmjs.org/ovsx/-/ovsx-1.5.0.tgz"
  sha256 "497bff2acc58b430660b95d7bd0d6c545fff76d0c71f488921f88c5d0e786860"
  license "EPL-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "cd035971b840301ee76dac33d3453560a60fe0a790374443d37af07c4ccc8535"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    error = shell_output("#{bin}/ovsx verify-pat 2>&1", 1)
    assert_match "Unable to read the namespace's name", error
  end
end
