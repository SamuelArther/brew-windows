class Tfocus < Formula
  desc "Tool for selecting and executing terraform plan/apply on specific resources"
  homepage "https://github.com/nwiizo/tfocus"
  url "https://github.com/nwiizo/tfocus/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "5e0d59a00f9a2d2b37979765544fef26870f3b2a0ce2311742972f05334b1916"
  license "MIT"
  head "https://github.com/nwiizo/tfocus.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "dd63096e66fb0b43376c5c90747c22774f020ed11ba2f79d5d821f2c01bbf7eb"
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
    assert_match version.to_s, shell_output("#{bin}/tfocus --version")

    output = shell_output("#{bin}/tfocus 2>&1", 1)
    assert_match "No Terraform files found in the current directory", output
  end
end
