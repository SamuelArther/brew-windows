class ImmichCli < Formula
  desc "Command-line interface for self-hosted photo manager Immich"
  homepage "https://immich.app/docs/features/command-line-interface"
  url "https://registry.npmjs.org/@immich/cli/-/cli-4.0.1.tgz"
  sha256 "b80eb3f259f415cf0eaaa0fa299debba31a195c1f665b7e3982328bac1fc2ad9"
  license "AGPL-3.0-only"

  bottle do
    sha256 cellar: :any, x86_64_windows: "97b1a8cb2b7d7fa08c8e0dad3b71beb6d7fafb82e75b0ad13d5371259fa8ddd7"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/immich --version")
    assert_match "No auth file exists. Please login first.", shell_output("#{bin}/immich server-info", 1)
  end
end
