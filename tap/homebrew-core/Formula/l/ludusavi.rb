class Ludusavi < Formula
  desc "Backup tool for PC game saves"
  homepage "https://github.com/mtkennerly/ludusavi"
  url "https://github.com/mtkennerly/ludusavi/archive/refs/tags/v0.32.2.tar.gz"
  sha256 "83c71d04b43b98631bf804093228f60992f4cee9172ae00157f05e2fa31c0d61"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "31080c482073c6c78f554114a9e0c557bdc2829bda1378b5fb905121ecc51c12"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  uses_from_macos "bzip2"

  on_linux do
    depends_on "glib"
    depends_on "gtk+3"
  end

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ludusavi -V")
    assert_empty shell_output("#{bin}/ludusavi backups").strip
  end
end
