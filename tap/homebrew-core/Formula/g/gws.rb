class Gws < Formula
  desc "Manage workspaces composed of git repositories"
  homepage "https://streakycobra.github.io/gws/"
  url "https://github.com/StreakyCobra/gws/archive/refs/tags/0.2.0.tar.gz"
  sha256 "f92b7693179c2522c57edd578abdb90b08f6e2075ed27abd4af56c1283deab1a"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "f81509b7a8068394c3a0ddc474d0be3d53b5fa6287a04400d5a1f391da0beaaa"
  end

  on_macos do
    depends_on "bash"
  end

  conflicts_with "googleworkspace-cli", because: "both install a `gws` binary"

  deny_network_access!

  def install
    bin.install "src/gws"

    bash_completion.install "completions/bash"
    zsh_completion.install "completions/zsh"
  end

  test do
    system "git", "init", "project"
    system bin/"gws", "init"
    output = shell_output("#{bin}/gws status")
    assert_equal "project:\n  *                           Clean [Local only repository]\n", output
  end
end
