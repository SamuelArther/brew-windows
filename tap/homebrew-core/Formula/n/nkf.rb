class Nkf < Formula
  desc "Network Kanji code conversion Filter (NKF)"
  homepage "https://github.com/nurse/nkf"
  url "https://deb.debian.org/debian/pool/main/n/nkf/nkf_2.1.5.orig.tar.gz"
  sha256 "d1a7df435847a79f2f33a92388bca1d90d1b837b1b56523dcafc4695165bad44"
  license "Zlib"
  compatibility_version 1

  livecheck do
    url "https://deb.debian.org/debian/pool/main/n/nkf/"
    regex(/href=.*?nkf[._-]v?(\d+(?:\.\d+)+)\.orig\.t/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "7c0808718fb1664651fb88a3f998845a339a367b6c42571ac38817e9ffdc6a52"
  end

  deny_network_access!

  def install
    inreplace "Makefile", "$(prefix)/man", "$(prefix)/share/man"
    system "make", "CC=#{ENV.cc}"
    # Have to specify mkdir -p here since the intermediate directories
    # don't exist in an empty prefix
    system "make", "install", "prefix=#{prefix}", "MKDIR=mkdir -p"
  end

  test do
    system bin/"nkf", "--version"
  end
end
