class Gnhf < Formula
  desc "Autonomous agent orchestrator for long-running coding tasks"
  homepage "https://github.com/kunchenguid/gnhf"
  url "https://registry.npmjs.org/gnhf/-/gnhf-0.1.54.tgz"
  sha256 "f10e01da1438ea07e1908a5252c452f6f4e36d987524fd2d87abbd558dc6a9ec"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "0c99f8fcba9d3410fff43b64d803c43e46490e7f847bd9a2767c172f4634beb4"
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
