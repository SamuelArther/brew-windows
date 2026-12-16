class Skills < Formula
  desc "Open agent skills ecosystem"
  homepage "https://skills.sh"
  url "https://registry.npmjs.org/skills/-/skills-1.11.0.tgz"
  sha256 "57bf321648ffa65500fcb6e14bcdc5a3ca19316b7e4d2a000aa2ee8ab77d2509"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "5b3d7e41e9dfd2f82396c06b649e66eec518f2539149f92ff6534bc62d19cb75"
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
