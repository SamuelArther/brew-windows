class BibtexTidy < Formula
  desc "Cleaner and Formatter for BibTeX files"
  homepage "https://flamingtempura.github.io/bibtex-tidy/"
  url "https://registry.npmjs.org/bibtex-tidy/-/bibtex-tidy-1.16.1.tgz"
  sha256 "a7a4b6d1984e8dd0002759ecf26113d49e24ab220b30cfb815e89f9af77f1b73"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "5e19c766f1a646901fe09b1a733e6735af7a29d387e5d8a835df774f702d3d3e"
  end

  depends_on "node"

  deny_network_access!

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    test_file = testpath/"test.bib"
    test_file.write <<~BIBTEX
      @article{example,
        author = {Author},
        title = {Title},
        year = {2024}
      }
    BIBTEX

    output = shell_output("#{bin}/bibtex-tidy #{test_file}")
    assert_match "Done. Successfully tidied 1 entries.", output
  end
end
