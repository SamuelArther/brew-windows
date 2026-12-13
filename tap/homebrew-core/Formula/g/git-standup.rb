class GitStandup < Formula
  desc "Git extension to generate reports for standup meetings"
  homepage "https://github.com/nilbuild/git-standup"
  url "https://github.com/nilbuild/git-standup/archive/refs/tags/2.3.2.tar.gz"
  sha256 "48d5aaa3c585037c950fa99dd5be8a7e9af959aacacde9fe94143e4e0bfcd6ba"
  license "MIT"
  head "https://github.com/nilbuild/git-standup.git", branch: "master"

  conflicts_with "git-extras", because: "both install `git-standup` binaries"

  deny_network_access!

  bottle do
    sha256 cellar: :any, x86_64_windows: "b6aa49e17c4b3a0eb1f6be5bf421f01389ca76bf4830368ff5f18f3e026f8cdb"
  end

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    system "git", "init"
    (testpath/"test").write "test"
    system "git", "add", testpath/"test"
    system "git", "commit", "--message", "test"
    system "git", "standup"
  end
end
