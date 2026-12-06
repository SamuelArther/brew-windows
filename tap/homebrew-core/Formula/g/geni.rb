class Geni < Formula
  desc "Standalone database migration tool"
  homepage "https://github.com/emilpriver/geni"
  url "https://github.com/emilpriver/geni/archive/refs/tags/v1.3.4.tar.gz"
  sha256 "2a57169850dded856604ff39f58e935b8678cc59b4d29be116a53557dc040d4a"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "a8f437dd9e172f8ddb375bc82167667134d6d1e58665173de2d9f8972a3d5f0b"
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
