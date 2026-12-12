class Skills < Formula
  desc "Open agent skills ecosystem"
  homepage "https://skills.sh"
  url "https://registry.npmjs.org/skills/-/skills-1.10.1.tgz"
  sha256 "0b8fe0665d273a8c8a286371ed5281adfcb7f53103c385027ee77c9a9ef5fee1"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "edc79f2e0b1c8d9e1e88db8348d1e97bcd8f78d3baab27c5bd1ed6da3b93f965"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills --version")
    assert_match "No project skills found", shell_output("#{bin}/skills list")
    system bin/"skills", "init", "test-skill"
    assert_path_exists testpath/"test-skill/SKILL.md"
  end
end
