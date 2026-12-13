class Titlecase < Formula
  desc "Script to convert text to title case"
  homepage "http://plasmasturm.org/code/titlecase/"
  url "https://github.com/ap/titlecase/archive/refs/tags/v1.015.tar.gz"
  sha256 "908ef5c40d103200bcc9bd8a55171f20e14d09166aaa556dc91611567d695811"
  license "MIT"
  head "https://github.com/ap/titlecase.git", branch: "master"

  deny_network_access!

  bottle do
    sha256 cellar: :any, x86_64_windows: "985bd1b5fd388786489a6341960738c3d8546dff356d6e6ac96cc002cc1322a0"
  end

  def install
    bin.install "titlecase"
  end

  test do
    (testpath/"test").write "homebrew"
    assert_equal "Homebrew\n", shell_output("#{bin}/titlecase test")
  end
end
