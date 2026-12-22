class Skills < Formula
  desc "Open agent skills ecosystem"
  homepage "https://skills.sh"
  url "https://registry.npmjs.org/skills/-/skills-1.12.1.tgz"
  sha256 "0318773a846e48ed3acd8b545525d47244ed47be882900191dcb7337315bbc40"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "3d250b9e83eddfafb053f9adcd5e8ab02db3619227c93a8a361df6838368144e"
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
