class Ovsx < Formula
  desc "Command-line interface for Eclipse Open VSX"
  homepage "https://www.npmjs.com/package/ovsx"
  url "https://registry.npmjs.org/ovsx/-/ovsx-1.5.1.tgz"
  sha256 "b561a633d6b936154f390257777adfd697aaf3585714ff0378630772c002ca76"
  license "EPL-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "04320cc2db0a47fc3506138b48b1ee38bb4fdf8c2f3842644ca38456766cdab2"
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
