class TfstateLookup < Formula
  desc "Lookup resource attributes in tfstate"
  homepage "https://github.com/fujiwara/tfstate-lookup"
  url "https://github.com/fujiwara/tfstate-lookup/archive/refs/tags/v1.12.3.tar.gz"
  sha256 "372d780e5110ab607e722bcfe06dfbb4a8c1708d96445b41fa2ab3b584f8fd21"
  license "MPL-2.0"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "af1c9f2f6d8c44986b014b6f2305a76f4e030ba20bf44c35175f7c0122ef12e5"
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
