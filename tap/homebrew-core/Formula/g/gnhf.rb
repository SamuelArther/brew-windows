class Gnhf < Formula
  desc "Autonomous agent orchestrator for long-running coding tasks"
  homepage "https://github.com/kunchenguid/gnhf"
  url "https://registry.npmjs.org/gnhf/-/gnhf-0.1.55.tgz"
  sha256 "cae9d963c0cae67492b5c8defee050c2424b4ba692387a06b06476808ae501a1"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "477f4f225adfaafb92052c0f80c54e971de5894a6ad085b9a1619ac28116d10d"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gnhf --version")

    output = shell_output("#{bin}/gnhf --current-branch 2>&1", 1)
    assert_match "gnhf: This command must be run inside a Git repository", output
  end
end
