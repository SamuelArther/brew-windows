class E2b < Formula
  desc "CLI to manage E2B sandboxes and templates"
  homepage "https://e2b.dev"
  url "https://registry.npmjs.org/@e2b/cli/-/cli-2.26.1.tgz"
  sha256 "53a8e20f4f71683e18fa7f223fc61f291a1a74f0d6a05baebc6917760e11ee89"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e89284648987817fdb3ae4db0a85641e5ae7769160daf1057c9ab678dfd28817"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/e2b --version")
    assert_match "Not logged in", shell_output("#{bin}/e2b auth info")
  end
end
