class TaLib < Formula
  desc "Tools for market analysis"
  homepage "https://ta-lib.org/"
  url "https://github.com/ta-lib/ta-lib/releases/download/v0.8.4/ta-lib-0.8.4-src.tar.gz"
  sha256 "e8f8f5a61e6b0981d2314485d5151660735828ba461fbd7ebced1d1312edcae3"
  license "BSD-3-Clause"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e816ee6bbacfc87ed221633d2db7ebd2fba26ac8dff40d61fab821f3939965e2"
  end

  on_macos do
    depends_on "autoconf" => :build
    depends_on "automake" => :build
    depends_on "libtool" => :build
  end

  deny_network_access!

  def install
    ENV.deparallelize
    # Call autoreconf on macOS to fix -flat_namespace usage
    system "autoreconf", "--force", "--install", "--verbose" if OS.mac?
    system "./configure", *std_configure_args
    system "make", "install"
    bin.install "src/tools/ta_regtest/.libs/ta_regtest"
  end

  test do
    system bin/"ta_regtest"
  end
end
