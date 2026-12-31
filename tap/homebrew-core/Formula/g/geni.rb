class Geni < Formula
  desc "Standalone database migration tool"
  homepage "https://github.com/emilpriver/geni"
  url "https://github.com/emilpriver/geni/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "c73c51ead2621fc90aa27a7f845caba81713290933f559fe14df94aa45f03e17"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "cf8905401fd1854bf28263bd34d05327a72d2d436388ab584b0f935107dd6810"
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
    ENV["DATABASE_URL"] = "sqlite3://test.sqlite"
    system bin/"geni", "create"
    assert_path_exists testpath/"test.sqlite", "failed to create test.sqlite"
    assert_match version.to_s, shell_output("#{bin}/geni --version")
  end
end
