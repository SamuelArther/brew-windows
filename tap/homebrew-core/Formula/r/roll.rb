class Roll < Formula
  desc "CLI program for rolling a dice sequence"
  homepage "https://matteocorti.github.io/roll/"
  url "https://github.com/matteocorti/roll/releases/download/v2.8.0/roll-2.8.0.tar.gz"
  sha256 "4ef5463b4e2b39fb1027a1d7f6d3ee5fae863c84d1657e79cc548a03b760a110"
  license "GPL-2.0-or-later"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "9f143e022f40611d97f18564d506a5a658078ef8ae483f0ee68667efc5f889fe"
  end

  head do
    url "https://github.com/matteocorti/roll.git", branch: "master"
    depends_on "autoconf" => :build
    depends_on "automake" => :build
  end

  on_macos do
    depends_on "pkgconf" => :build
  end

  deny_network_access!

  def install
    system "./regen.sh" if build.head?
    system "./configure", "--disable-debug", "--disable-dependency-tracking",
                          "--prefix=#{prefix}"
    system "make", "install"
  end

  test do
    system bin/"roll", "1d6"
  end
end
