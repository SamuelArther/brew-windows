class RRig < Formula
  desc "R Installation Manager"
  homepage "https://github.com/r-lib/rig"
  url "https://github.com/r-lib/rig/archive/refs/tags/v0.12.0.tar.gz"
  sha256 "4b9b035e118b7dacda29553278a75e42184e0646570f9798505d66cfbf07f7c2"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "0449c16212796f98524e0a934cbcf06a42d284102059082140d1abe0bb899926"
  end

  depends_on "rust" => :build

  conflicts_with "rig", because: "both install `rig` binary"

  # `build.rs` script for `rig` crate has a complicated logic for downloading resources at build-time
  # See https://github.com/r-lib/rig/blob/main/src/repos/allpackages_embed/generate.rs for more details
  # Allowing network access during `:build` phase to reduce maintenance burden for `:fetch` phase
  allow_network_access! :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rig --version")
    output = shell_output("#{bin}/rig default 2>&1", 1)
    assert_match "No default R version is set", output
  end
end
