class Czg < Formula
  desc "Interactive Commitizen CLI that generate standardized commit messages"
  homepage "https://cz-git.qbb.sh"
  url "https://registry.npmjs.org/czg/-/czg-1.14.1.tgz"
  sha256 "13eb12d5e454426e61d56920c75a537c9510a9eb20e8d6ecb41c757883d28d62"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "6045e8ff9dff1f0ae30953686f7d0b93675c6c810ec21a65f319995fde01dec3"
  end

  depends_on "node"

  deny_network_access!

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal "#{version}\n", shell_output("#{bin}/czg --version")
    # test: git staging verifies is working
    system "git", "init"
    assert_match ">>> No files added to staging! Did you forget to run `git add` ?",
      shell_output("NO_COLOR=1 #{bin}/czg 2>&1", 1)
  end
end
