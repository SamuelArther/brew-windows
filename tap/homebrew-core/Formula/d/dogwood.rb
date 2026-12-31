class Dogwood < Formula
  desc "Check, format, and replay Dogwood policies"
  homepage "https://github.com/dogwood-policy/dogwood"
  url "https://static.crates.io/crates/dogwood-cli/dogwood-cli-1.3.0.crate"
  sha256 "e8261922a412f0e0d8b79a8aa323bb4f1dddf4d9c2e8149dd9b63a4688d67542"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "6cd1c5cc261a73ebe63a9dc6225c67765e14eec3d07e325403ceac14dc1f97c4"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dogwood --version")

    (testpath/"policy.dw").write "permit (principal, action, resource) when { true };"
    assert_equal <<~EOS, shell_output("#{bin}/dogwood format policy.dw")
      permit (principal, action, resource)
      when { true };
    EOS
  end
end
