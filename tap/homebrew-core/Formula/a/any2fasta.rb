class Any2fasta < Formula
  desc "Convert various sequence formats to FASTA"
  homepage "https://github.com/tseemann/any2fasta"
  url "https://github.com/tseemann/any2fasta/archive/refs/tags/v1.0.21.tar.gz"
  sha256 "13b8d606a250aa7a1e22edd42eae01417846a9bce61e61c478db89ac56e6250e"
  license "GPL-3.0-only"
  compatibility_version 1

  bottle do
    sha256 cellar: :any, x86_64_windows: "d01e0a8fffd08794bfb3f582f858661830ac19a871731e38ec307b3c16b2978b"
  end

  uses_from_macos "perl"

  deny_network_access!

  def install
    bin.install "any2fasta"
  end

  test do
    # https://github.com/tseemann/any2fasta/blob/master/test/test.clw
    (testpath/"test.clw").write <<~CLW
      CLUSTAL W (1.81) multiple sequence alignment

      gene02          ATGCTAGAATATGCTCTGAG--ATATTCAATATATCGTGCTAGGATATGCTCTGAGATAT
      gene01          ATGCRAGGATATGCTCTGAGATATATTCTATATATCGTGCTAGGATATGCTCTGAGATAT
      gene03          ATGCT---ACATGCTCTGAGACATATTCTATATATCGTGCTAGG---TGCTCTGAGATAT
                      ****    * **********  ****** ***************   *************

      gene02          ANNCTAGATATCGGCTAGGATATGTTCTGAGATATATTCTTTTATATCG
      gene01          ATTCTATATATCGGCTAGGATATGCTCTGAGATATATTC-TATATATCG
      gene03          ATTCTATATATCGGCTAGGATATGCTCTGAGATATATTC-TATATATCG
                      *  *** ***************** ************** * *******
    CLW

    assert_match <<~FASTA, shell_output("#{bin}/any2fasta -q test.clw")
      >gene02
      ATGCTAGAATATGCTCTGAG--ATATTCAATATATCGTGCTAGGATATGCTCTGAGATAT
      ANNCTAGATATCGGCTAGGATATGTTCTGAGATATATTCTTTTATATCG
      >gene01
      ATGCRAGGATATGCTCTGAGATATATTCTATATATCGTGCTAGGATATGCTCTGAGATAT
      ATTCTATATATCGGCTAGGATATGCTCTGAGATATATTC-TATATATCG
      >gene03
      ATGCT---ACATGCTCTGAGACATATTCTATATATCGTGCTAGG---TGCTCTGAGATAT
      ATTCTATATATCGGCTAGGATATGCTCTGAGATATATTC-TATATATCG
    FASTA
  end
end
