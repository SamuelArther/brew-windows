class Seqtk < Formula
  desc "Toolkit for processing sequences in FASTA/Q formats"
  homepage "https://github.com/lh3/seqtk"
  url "https://github.com/lh3/seqtk/archive/refs/tags/v1.7.tar.gz"
  sha256 "578f107d9aa2bbc57aa50ba1d623857efdd04edcf5fd6750f447ed8686367c8b"
  license "MIT"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "0f713a6d6abcddd433e8417e8333b9a0a85f31ec7c442b03831f7efe8e2c5ae2"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  deny_network_access!

  def install
    system "make"
    bin.install "seqtk"
  end

  test do
    (testpath/"test.fasta").write <<~FASTA
      >U00096.2:1-70
      AGCTTTTCATTCTGACTGCAACGGGCAATATGTCT
      CTGTGTGGATTAAAAAAAGAGTGTCTGATAGCAGC
    FASTA
    assert_match "TCTCTG", shell_output("#{bin}/seqtk seq test.fasta")
  end
end
