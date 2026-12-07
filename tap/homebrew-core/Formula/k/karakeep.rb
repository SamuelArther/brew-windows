class Karakeep < Formula
  desc "CLI tool for self-hostable bookmark-everything app karakeep"
  homepage "https://karakeep.app/"
  url "https://registry.npmjs.org/@karakeep/cli/-/cli-0.36.0.tgz"
  sha256 "77af0e28e6777b1b883b258e1ffce2038de3aa29f0d5273c1b32026d41c1155b"
  license "AGPL-3.0-only"

  bottle do
    sha256 cellar: :any, x86_64_windows: "6cdc466e48d69b7af0885ab24d5745c30c36f94c95119123574ecc9e67062a34"
  end

  depends_on "node"

  allow_network_access! :test

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/karakeep --version")

    ENV["KARAKEEP_API_KEY"] = "invalid"
    ENV["KARAKEEP_SERVER_ADDR"] = "localhost:#{free_port}"

    assert_match "Error: Failed to query bookmarks", shell_output("#{bin}/karakeep bookmarks list 2>&1")
  end
end
