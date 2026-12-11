class Npq < Formula
  desc "Audit npm packages before you install them"
  homepage "https://github.com/lirantal/npq"
  url "https://registry.npmjs.org/npq/-/npq-3.27.7.tgz"
  sha256 "15712108be985a20a94888dd8952552fb26e47f8e87ae711c05d8eefd516e457"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "2126e0a1c3ddec61c245d7445c6b01d755ffc0595900c6cb931e9dbcdf4bee66"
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
