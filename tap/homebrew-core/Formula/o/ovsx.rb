class Ovsx < Formula
  desc "Command-line interface for Eclipse Open VSX"
  homepage "https://www.npmjs.com/package/ovsx"
  url "https://registry.npmjs.org/ovsx/-/ovsx-1.5.0.tgz"
  sha256 "497bff2acc58b430660b95d7bd0d6c545fff76d0c71f488921f88c5d0e786860"
  license "EPL-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "cf48e3318cb9be0e79bf4e42a73addeafdc4fb70ad3f2eb6c8cef157c50499b2"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir[libexec/"bin/*"]
  end

  test do
    error = shell_output("#{bin}/ovsx verify-pat 2>&1", 1)
    assert_match "Unable to read the namespace's name", error
  end
end
