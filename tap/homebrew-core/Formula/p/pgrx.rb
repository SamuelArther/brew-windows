class Pgrx < Formula
  desc "Build Postgres Extensions with Rust"
  homepage "https://github.com/pgcentralfoundation/pgrx"
  url "https://github.com/pgcentralfoundation/pgrx/archive/refs/tags/v0.20.1.tar.gz"
  sha256 "3ccc7efc9a9964723fb90694f7e02b78168ff1f912bc37c4623e155c3f0e9fa3"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "9d51169aec7d6355dbb40ec8391948535f09c3167c256bc49fbaa7f8a6662d7f"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => [:build, :test]

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "cargo-pgrx")
  end

  test do
    system formula_opt_bin("rust")/"cargo", "pgrx", "new", "my_extension"
    assert_path_exists testpath/"my_extension/my_extension.control"
  end
end
