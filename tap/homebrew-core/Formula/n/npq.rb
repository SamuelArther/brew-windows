class Npq < Formula
  desc "Audit npm packages before you install them"
  homepage "https://github.com/lirantal/npq"
  url "https://registry.npmjs.org/npq/-/npq-3.27.10.tgz"
  sha256 "a2f598e177ea26d56ec01cbf20c0f3a74b64337863aecd8c5ff2751f76cd5bb3"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "ccdbd9a9ee1261b991fd38eb85b8a7f47fbb56cba22c195dc83e6b54c836083a"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/npq --version")

    output = shell_output("#{bin}/npq install npq@3.5.3 --dry-run", 1)
    assert_match "Package Health - Detected an old package", output
  end
end
