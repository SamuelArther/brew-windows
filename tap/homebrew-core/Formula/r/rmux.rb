class Rmux < Formula
  desc "Terminal multiplexer with a tmux-style CLI and daemon runtime"
  homepage "https://rmux.io"
  url "https://static.crates.io/crates/rmux/rmux-0.11.0.crate"
  sha256 "a4a2adb4cf6cfcf925edd66c99ec3fedec9d10342261b25418cc4f0d7c670900"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    sha256 cellar: :any, x86_64_windows: "ecaff3aafbc173207d6a4d9f370a85d1e8974f77a6cb8e54a7c9af31ceb6afd8"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
    man1.install "docs/man/rmux.1"
  end

  test do
    assert_match "rmux #{version}", shell_output("#{bin}/rmux -V")
    diagnostics = JSON.parse(shell_output("#{bin}/rmux diagnose --json"))
    assert_equal version.to_s, diagnostics.fetch("version")
  end
end
