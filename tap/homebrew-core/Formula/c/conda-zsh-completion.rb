class CondaZshCompletion < Formula
  desc "Zsh completion for conda"
  homepage "https://github.com/conda-incubator/conda-zsh-completion"
  url "https://github.com/conda-incubator/conda-zsh-completion/archive/refs/tags/v0.13.tar.gz"
  sha256 "ec0c0665a4051baa25e6ca6a4d7c2aea6bad9684914b766dc404edd32a167a66"
  license "BSD-3-Clause"
  head "https://github.com/conda-incubator/conda-zsh-completion.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "59a7d172f222c6cc8fec3c5d6fe9d842526a06960b0207c8d0d5d6859b90e776"
  end

  uses_from_macos "zsh" => :test

  deny_network_access!

  def install
    inreplace "_conda", "/opt/homebrew", HOMEBREW_PREFIX
    zsh_completion.install "_conda"
  end

  test do
    assert_match(/^_conda \(\) \{/,
      shell_output("zsh -c 'fpath=(#{zsh_completion} $fpath); autoload _conda; which _conda'"))
  end
end
