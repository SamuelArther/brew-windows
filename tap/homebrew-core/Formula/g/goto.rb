class Goto < Formula
  desc "Bash tool for navigation to aliased directories with auto-completion"
  homepage "https://iridakos.com/programming/2019/04/10/shell-navigation-with-autocomplete"
  url "https://github.com/iridakos/goto/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "460fe3994455501b50b2f771f999ace77ade295122e90e959084047dbfb1f0dc"
  license "MIT"

  deny_network_access!

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "2f212bd888c92785123c70f7a52d16d1f55e6d61fe78c20838c2b575d4d0b42e"
  end

  def install
    bash_completion.install "goto.sh"
  end

  test do
    assert_match "-F _complete_goto_bash",
      shell_output("bash -c 'source #{bash_completion}/goto.sh && complete -p goto'")
  end
end
