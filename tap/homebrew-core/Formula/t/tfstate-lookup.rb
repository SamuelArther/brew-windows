class TfstateLookup < Formula
  desc "Lookup resource attributes in tfstate"
  homepage "https://github.com/fujiwara/tfstate-lookup"
  url "https://github.com/fujiwara/tfstate-lookup/archive/refs/tags/v1.13.0.tar.gz"
  sha256 "dad1c9237f4d583348934176a97f356013cb76d3fc9b990f50961d422c8c91bd"
  license "MPL-2.0"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "21c52158a76feec9418d52eddf692a74a0bcc5f52946afdbb55a7e9d50d097eb"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args, "./cmd/tfstate-lookup"
  end

  test do
    (testpath/"terraform.tfstate").write <<~JSON
      {
        "version": 4,
        "terraform_version": "1.7.2",
        "resources": []
      }
    JSON

    output = shell_output("#{bin}/tfstate-lookup -dump")
    assert_match "{}", output
  end
end
