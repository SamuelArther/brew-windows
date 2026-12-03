class Skills < Formula
  desc "Open agent skills ecosystem"
  homepage "https://skills.sh"
  url "https://registry.npmjs.org/skills/-/skills-1.10.0.tgz"
  sha256 "4dfcd0ce3833d318e95330ff7d587746a71a8f35bd23a490635c956ce01e7c84"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "b2163ef969b9fe6c17d4a808eb7251b3ea639c4074c23f96bb0807126c950f38"
  end

  depends_on "node"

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
