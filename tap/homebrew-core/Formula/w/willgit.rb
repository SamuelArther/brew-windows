class Willgit < Formula
  desc "William's miscellaneous git tools"
  homepage "https://github.com/DanielVartanov/willgit"
  url "https://github.com/DanielVartanov/willgit/archive/refs/tags/1.0.0.tar.gz"
  sha256 "3bb99d6ec2614a90f40962311daf51f393b3d0abfdb0f9e0a14ba7340b33a2c8"
  license "MIT"
  head "https://github.com/DanielVartanov/willgit.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "b06ea00895fd958e178c309ca11f5608a52a36fc5f317737275d427dad76e23e"
  end

  uses_from_macos "ruby"

  deny_network_access!

  def install
    prefix.install "bin"
  end

  test do
    system "git", "init", "--initial-branch=main"
    (testpath/"README.md").write "# BrewTest"
    system "git", "add", "README.md"
    system "git", "commit", "-m", "init"
    assert_equal "Local branch: main", shell_output("git wtf").chomp
  end
end
