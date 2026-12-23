class Monocle < Formula
  desc "See through all BGP data with a monocle"
  homepage "https://github.com/bgpkit/monocle"
  url "https://github.com/bgpkit/monocle/archive/refs/tags/v1.6.4.tar.gz"
  sha256 "a6780aa230ffb97b9ec5500694d0adf7e7d16306d235a86bdc1b51e44027d3c0"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "b6ab9b087ae66b4d850816a1d6732839610bf8d9619f9bc2cce8119844f6503b"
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
    output = shell_output("#{bin}/monocle time 1735322400 --simple")
    assert_match "2024-12-27T18:00:00+00:00", output
  end
end
