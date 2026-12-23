class Skills < Formula
  desc "Open agent skills ecosystem"
  homepage "https://skills.sh"
  url "https://registry.npmjs.org/skills/-/skills-1.12.2.tgz"
  sha256 "36871b01fd75c733250bab6741e575e3afd9f19dbbb3c1cc398eaeff475e72ec"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "7c522f62acb0ffa00303f73acf8d6b042585d3e71eeb86dbf03b994ae1737c2b"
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
