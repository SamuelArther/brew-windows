class StarlarkRust < Formula
  desc "Rust implementation of the Starlark language"
  homepage "https://github.com/meta/starlark-rust"
  url "https://static.crates.io/crates/starlark_bin/starlark_bin-0.14.2.crate"
  sha256 "8da629094ce8ae2ce370cbc0842981417eb2d5c146e49951441c7f6926e4a827"
  license "Apache-2.0"
  head "https://github.com/meta/starlark-rust.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "90ccf4911a3db24c9eb3700e99c16d47d27abf60e7b6cca157d64b8c47d5ac6c"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "generate-lockfile" if build.head?
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: build.head? ? "starlark_bin" : ".")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/starlark --version")

    (testpath/"test.bzl").write <<~BAZEL
      def hello_world():
          print("Hello, world!")
      hello_world()
    BAZEL

    output = shell_output("#{bin}/starlark --check test.bzl")
    assert_equal "1 files, 0 errors, 0 warnings, 0 advices, 0 disabled", output.chomp
  end
end
