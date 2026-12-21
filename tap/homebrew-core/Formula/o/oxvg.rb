class Oxvg < Formula
  desc "Fastest SVG toolchain for optimisation, minification, linting, and actions"
  homepage "https://github.com/noahbald/oxvg"
  url "https://github.com/noahbald/oxvg/archive/refs/tags/v0.0.11.tar.gz"
  sha256 "7f4c1c65fc7e4db82b66cc9960afc7df0b3e0a1eb26bfc6870683756462bfbda"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "5a58445670d78a4b99f6ce821ec223ba7639ce3dc52ae1ecf45983bbab937dbf"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/oxvg")
  end

  test do
    input = '<svg><path d="m0 0l0 1"/></svg>'
    assert_equal '<svg><path d="M0 0v1"/></svg>', pipe_output("#{bin}/oxvg optimise", input, 0)
  end
end
