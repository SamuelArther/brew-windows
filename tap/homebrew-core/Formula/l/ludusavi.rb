class Ludusavi < Formula
  desc "Backup tool for PC game saves"
  homepage "https://github.com/mtkennerly/ludusavi"
  url "https://github.com/mtkennerly/ludusavi/archive/refs/tags/v0.32.1.tar.gz"
  sha256 "187530a3f132c306abb7e0d039c871a30ba71590f1d7357edcc95788d36b1d4e"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "68f7f07d31070c69a061662c8ae19fea557c251295d3d0cc1fcc19956b9ea46e"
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
