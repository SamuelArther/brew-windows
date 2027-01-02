class RunKit < Formula
  desc "Universal multi-language runner and smart REPL"
  homepage "https://github.com/Esubaalew/run"
  url "https://github.com/Esubaalew/run/archive/refs/tags/v0.10.1.tar.gz"
  sha256 "cc53776d57e2c479d565e5f7d2a580df4c914aac31575e926500d0f8dfc2a651"
  license "Apache-2.0"
  head "https://github.com/Esubaalew/run.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "7da4445c44821810fa4db1b9efb388610a5fab466ff0292efeee1596e40cc287"
  end

  depends_on "rust" => :build

  conflicts_with "run", because: "both install a `run` binary"

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "brew", shell_output("#{bin}/run bash \"echo brew\"")
  end
end
