class Rmux < Formula
  desc "Terminal multiplexer with a tmux-style CLI and daemon runtime"
  homepage "https://rmux.io"
  url "https://static.crates.io/crates/rmux/rmux-0.11.1.crate"
  sha256 "e25067f7ccb5a51f0cc3fb813bfb5d1aec9bc7186e5163f4352b8b6e4902f7ee"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    sha256 cellar: :any, x86_64_windows: "24c1923e59e1fda96bf72bea26255cb79c32d1c4386b1d6c321de11b396510bc"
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
