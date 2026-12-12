class Ttyplot < Formula
  desc "Realtime plotting utility for terminal with data input from stdin"
  homepage "https://github.com/tenox7/ttyplot"
  url "https://github.com/tenox7/ttyplot/archive/refs/tags/1.9.1.tar.gz"
  sha256 "314f3473a7a41b6eb4210079d453221fdcd04a502509f404cb02888802b9252f"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "3800d0425c9bcb697ddadb1473441d642c9e8fb13b7ac7362094290ced3c0032"
  end

  depends_on "pkgconf" => :build
  uses_from_macos "ncurses"

  deny_network_access!

  def install
    system "make"
    bin.install "ttyplot"
  end

  test do
    # `ttyplot` writes directly to the TTY, and doesn't stop even when stdin is closed.
    assert_match "unit displayed beside vertical bar", shell_output("#{bin}/ttyplot -h")
  end
end
