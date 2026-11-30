class EmsFlasher < Formula
  desc "Software for flashing the EMS Gameboy USB cart"
  homepage "http://lacklustre.net/projects/ems-flasher/"
  url "https://pkg.freebsd.org/ports-distfiles/ems-flasher-0.03.tgz"
  mirror "http://lacklustre.net/projects/ems-flasher/ems-flasher-0.03.tgz"
  sha256 "d77723a3956e00a9b8af9a3545ed2c55cd2653d65137e91b38523f7805316786"
  license "MIT"

  # Last release on 2011-08-25, homepage certificate has expired
  deprecate! date: "2026-11-29", because: :unmaintained
  disable! date: "2027-05-29", because: :unmaintained

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "4d117af1de6885d8799f433aa1f33a1a09b61071fccc683acfa74f7802b908e3"
  end

  depends_on "pkgconf" => :build
  depends_on "libusb"

  deny_network_access!

  def install
    system "make"
    bin.install "ems-flasher"
  end

  test do
    system bin/"ems-flasher", "--version"
  end
end
