class Evnx < Formula
  desc "Comprehensive CLI tool for managing .env files"
  homepage "https://evnx.dev"
  url "https://github.com/urwithajit9/evnx/archive/refs/tags/v0.17.1.tar.gz"
  sha256 "9f01a5493649f63094ef59eb981a0a66ebb5a3d1b88f0516b2b8e3dbed19f1d8"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "d2ff2f8e130a1864f9dd59dbbe7deceb569ddcacf0030d4fdac89e6d01f58426"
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
    assert_match version.to_s, shell_output("#{bin}/evnx --version")

    system bin/"evnx", "init", "--yes"
    assert_path_exists testpath/".env"
    assert_match "All checks passed", shell_output("#{bin}/evnx validate")

    (testpath/".env.example").append_lines "API_KEY="
    assert_match "Validation failed", shell_output("#{bin}/evnx validate 2>&1", 1)
  end
end
