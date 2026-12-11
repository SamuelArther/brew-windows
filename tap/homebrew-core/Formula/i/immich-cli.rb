class ImmichCli < Formula
  desc "Command-line interface for self-hosted photo manager Immich"
  homepage "https://immich.app/docs/features/command-line-interface"
  url "https://registry.npmjs.org/@immich/cli/-/cli-3.4.2.tgz"
  sha256 "8d969b209e8bae9c24138eed99352ee813f03a3b36528802d60de9f50fa39f7b"
  license "AGPL-3.0-only"

  bottle do
    sha256 cellar: :any, x86_64_windows: "3c0fa686ecb78bd80d0be641631c467fc2c09a4f88c321e890ec852da4dd3608"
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
