class Tmpreaper < Formula
  desc "Clean up files in directories based on their age"
  homepage "https://packages.debian.org/sid/tmpreaper"
  url "https://ftp.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_1.6.18.tar.xz"
  sha256 "2ae7de0775b49abd222d09ad71360d795b40aa7c31253363e64c182966a37c00"
  license "GPL-2.0-only"

  livecheck do
    url "https://deb.debian.org/debian/pool/main/t/tmpreaper/"
    regex(/href=.*?tmpreaper[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "40ccfee947c63df92a35ec2c48956fba9ef21f630153688ff59faea1d9fc46a8"
  end

  on_linux do
    depends_on "e2fsprogs" => :build
    depends_on "util-linux" # for libmount
  end

  deny_network_access!

  def install
    system "./configure", "--sysconfdir=#{etc}", *std_configure_args
    system "make", "install"
  end

  test do
    touch "removed"
    sleep 3
    touch "not-removed"
    system sbin/"tmpreaper", "2s", "."
    refute_path_exists testpath/"removed"
    assert_path_exists testpath/"not-removed"
  end
end
