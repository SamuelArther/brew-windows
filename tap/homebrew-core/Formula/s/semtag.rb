class Semtag < Formula
  desc "Semantic tagging script for git"
  homepage "https://github.com/nico2sh/semtag"
  url "https://github.com/nico2sh/semtag/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "37890fc5bbdeba923b51ff615c4e99b002c95d922925ed1efefd117ad7934548"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "c19e9b35534b09bc0583ace60166e436177b4db4381fcbe925c9b544fb7ea715"
  end

  on_macos do
    depends_on "bash" # Needs Bash 4.x>
  end

  deny_network_access!

  def install
    bin.install "semtag"
  end

  test do
    touch "file.txt"
    system "git", "init"
    system "git", "add", "file.txt"
    system "git", "commit", "-m'test'"
    system bin/"semtag", "final"
    output = shell_output("git tag --list")
    assert_match "v0.0.1", output
  end
end
