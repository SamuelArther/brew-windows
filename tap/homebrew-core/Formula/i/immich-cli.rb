class ImmichCli < Formula
  desc "Command-line interface for self-hosted photo manager Immich"
  homepage "https://immich.app/docs/features/command-line-interface"
  url "https://registry.npmjs.org/@immich/cli/-/cli-4.0.0.tgz"
  sha256 "cec8385486e0ffec1075a6940f28bbd5b602afa0df0c659fbfff29de89423c69"
  license "AGPL-3.0-only"

  bottle do
    sha256 cellar: :any, x86_64_windows: "b0132a6bf74e84ea05810e18d2d1697c91065648c25e9bcc22e401b6f34f085f"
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
