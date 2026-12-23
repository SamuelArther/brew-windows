class Pdfcrack < Formula
  desc "PDF files password cracker"
  homepage "https://pdfcrack.sourceforge.net/"
  url "https://downloads.sourceforge.net/project/pdfcrack/pdfcrack/pdfcrack-0.23/pdfcrack-0.23.tar.gz"
  sha256 "7fa9e363ebd0cff468cb1b3f85008bfed0b56cc6b14b033a42b131e2b32022c3"
  license "GPL-2.0-or-later"

  deny_network_access!

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "ae0fea4a7abcbc2e08c2b6ab2e3651be369fe90658ee21fa67eb6a6d7e1c76f5"
  end

  def install
    system "make", "all"
    bin.install "pdfcrack"
  end

  test do
    system bin/"pdfcrack", "--version"
  end
end
