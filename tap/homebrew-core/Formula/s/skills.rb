class Skills < Formula
  desc "Open agent skills ecosystem"
  homepage "https://skills.sh"
  url "https://registry.npmjs.org/skills/-/skills-1.13.1.tgz"
  sha256 "b18818a543e48f9c6beb51e9417335cbefb2e4ba268bd7ceacf7fe0d3848a554"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "d5b6c9a760a40f63a8281555ddbe0c49470bf12c79c7d25a00b8f40441d507bc"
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
