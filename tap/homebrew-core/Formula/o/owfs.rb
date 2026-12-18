class Owfs < Formula
  desc "Monitor and control physical environment using Dallas/Maxim 1-wire system"
  homepage "https://owfs.org/"
  url "https://github.com/owfs/owfs/releases/download/v3.2p4/owfs-3.2p4.tar.gz"
  version "3.2p4"
  sha256 "af0a5035f3f3df876ca15aea13486bfed6b3ef5409dee016db0be67755c35fcc"
  license "GPL-2.0-only"

  bottle do
    sha256 cellar: :any, x86_64_windows: "50e6d7b620a8e9443bcb351207a0eb2dcdf2b6d2c02627db0d7ff5f019e6f8d5"
  end

  depends_on "pkgconf" => :build
  depends_on "libftdi"
  depends_on "libusb"

  # Fix -flat_namespace being used on Big Sur and later.
  patch do
    file "Patches/libtool/configure-big_sur.diff"
    type :unofficial
  end

  deny_network_access!

  def install
    ENV.append_to_cflags "-D_DARWIN_C_SOURCE" if OS.mac? && MacOS.version >= :sequoia

    args = %w[
      --disable-swig
      --disable-owtcl
      --disable-zero
      --disable-owpython
      --disable-owperl
      --disable-swig
      --enable-ftdi
      --enable-usb
    ]
    args << "--with-systemdsystemunitdir=#{lib}/systemd/system" if OS.linux?

    system "./configure", *args, *std_configure_args
    system "make", "install"
  end

  test do
    system bin/"owserver", "--version"
  end
end
