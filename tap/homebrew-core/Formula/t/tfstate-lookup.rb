class TfstateLookup < Formula
  desc "Lookup resource attributes in tfstate"
  homepage "https://github.com/fujiwara/tfstate-lookup"
  url "https://github.com/fujiwara/tfstate-lookup/archive/refs/tags/v1.14.0.tar.gz"
  sha256 "ea5f166dd68309400f08548d2ffe01691da8757bcaf8730f6884785cf612a004"
  license "MPL-2.0"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "7319e838cd3ad54c1b93b02727cf45ec9ec466ae9ef65c721eb6bffaedd7a082"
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
