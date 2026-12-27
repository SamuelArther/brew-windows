class Ctx7 < Formula
  desc "Manage AI coding skills and documentation context"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/ctx7/-/ctx7-0.13.9.tgz"
  sha256 "90c32ad0c7a005c71591c036b560bedd2952593aefeb36344e46fbbbc042e09a"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "b5b218d1291ec92b669d56bbea59033318a8f6b7d1fe40cfc87530fa9dfbbdc2"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctx7 --version")
    assert_match "Not logged in", shell_output("#{bin}/ctx7 whoami")
    system bin/"ctx7", "library", "react", "hooks"
  end
end
