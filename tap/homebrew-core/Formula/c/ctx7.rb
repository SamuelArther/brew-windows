class Ctx7 < Formula
  desc "Manage AI coding skills and documentation context"
  homepage "https://context7.com"
  url "https://registry.npmjs.org/ctx7/-/ctx7-0.13.10.tgz"
  sha256 "89911797a0875c9cdda062c0bd84d1adb8f9ed01e98c7d4f0a49ca1bb12cf2a5"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "958f060b01fcb02592bce6ed7770694485de66d5e89afc9d6e73552caf2abe9b"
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
