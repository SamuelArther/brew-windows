class Runyte < Formula
  desc "Terminal workspace built around a modal text editor"
  homepage "https://runyte.com"
  url "https://github.com/runyte/runyte/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "b24e8b413ee80c318339b0870235921684d06aae0e9f6b7684708359c8076829"
  license "MPL-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "abc91e22ada57eadf39f77b8cbf82cc6724e5dc7c2f244a1689ebefc05218c14"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  uses_from_macos "sqlite", since: :tahoe # requires sqlite3_set_clientdata

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    ENV["LIBSQLITE3_SYS_USE_PKG_CONFIG"] = "1"
    system "cargo", "install", *std_cargo_args
    bin.install_symlink "runyte" => "runed"
  end

  test do
    (testpath/"test.yaml").write <<-EOS
      random
    EOS
    assert_match "Error: invalid YAML", shell_output("#{bin}/runyte --editor --config test.yaml 2>&1", 1)
  end
end
