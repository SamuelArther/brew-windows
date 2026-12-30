class Nvimpager < Formula
  desc "Use NeoVim as a pager to view manpages, diffs, etc."
  homepage "https://github.com/lucc/nvimpager"
  url "https://github.com/lucc/nvimpager/archive/refs/tags/v0.15.0.tar.gz"
  sha256 "8d5a4bcd8dc5d4ae5bf66cd22d60470fddb98b4136afb389fad5598bde670160"
  license "BSD-2-Clause"
  head "https://github.com/lucc/nvimpager.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "3987c4b40b969e68597416bbab6c546d92ff0b1670f91a6b746f1e3182713151"
  end

  depends_on "scdoc" => :build
  depends_on "neovim"

  deny_network_access!

  def install
    system "make", "PREFIX=#{prefix}", "install"
  end

  def caveats
    <<~EOS
      To use nvimpager as your default pager, add `export PAGER=nvimpager`
      to your shell configuration.
    EOS
  end

  test do
    (testpath/"test.txt").write <<~EOS
      This is test
    EOS

    assert_match(/This is test/, shell_output("#{bin}/nvimpager test.txt"))
  end
end
