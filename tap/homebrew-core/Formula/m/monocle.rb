class Monocle < Formula
  desc "See through all BGP data with a monocle"
  homepage "https://github.com/bgpkit/monocle"
  url "https://github.com/bgpkit/monocle/archive/refs/tags/v1.6.3.tar.gz"
  sha256 "7ee855768e074f92f276a446d500568d00646c5bed0bec89d1141948f2902653"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "fcf23ecb2bd15701264538ff5288ba8b0576e7dbf1feaaa6226627c3693d1c99"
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
