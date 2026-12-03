class Ffind < Formula
  include Language::Python::Shebang

  desc "Friendlier find"
  homepage "https://github.com/sjl/friendly-find"
  url "https://github.com/sjl/friendly-find/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "cf30e09365750a197f7e041ec9bbdd40daf1301e566cd0b1a423bf71582aad8d"
  license "GPL-3.0-only"

  bottle do
    sha256 cellar: :any, x86_64_windows: "03d4c0db14bb5cdaeaf7a6721dfca16af9ee1f8092e5e8795caba65d86a265e6"
  end

  uses_from_macos "python"

  conflicts_with "sleuthkit", because: "both install a `ffind` executable"

  deny_network_access!

  def install
    rewrite_shebang detected_python_shebang(use_python_from_path: true), "ffind"
    bin.install "ffind"
    man1.install "ffind.1"
  end

  test do
    system bin/"ffind"
  end
end
