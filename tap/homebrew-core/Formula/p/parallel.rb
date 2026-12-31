class Parallel < Formula
  desc "Shell command parallelization utility"
  homepage "https://savannah.gnu.org/projects/parallel/"
  url "https://ftpmirror.gnu.org/parallel/parallel-20261222.tar.bz2"
  mirror "https://ftp.gnu.org/gnu/parallel/parallel-20261222.tar.bz2"
  sha256 "12fff24f1e78d0d7c8ae68897905162226098723c0e5e58faacbec060ea84d7f"
  license "GPL-3.0-or-later"
  version_scheme 1
  head "https://git.savannah.gnu.org/git/parallel.git", branch: "master"

  livecheck do
    url :homepage
    regex(/GNU Parallel v?(\d{6,8}).*? released/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "50a540955461ffc0052945ad5ab84ac65eafe15cdcb309a0178a6b8d41ec23ee"
  end

  conflicts_with "moreutils", because: "both install a `parallel` executable"

  deny_network_access!

  def install
    ENV.append_path "PATH", bin

    system "./configure", "--prefix=#{prefix}"
    system "make", "install"
    bash_completion.install share/"bash-completion/completions/parallel"
  end

  def caveats
    <<~EOS
      To use the --csv option, the Perl Text::CSV module has to be installed.
      You can install it via:
        perl -MCPAN -e'install Text::CSV'
    EOS
  end

  test do
    assert_equal "test\ntest\n",
                 shell_output("#{bin}/parallel --will-cite echo ::: test test")
  end
end
