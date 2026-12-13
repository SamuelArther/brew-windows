class GitGame < Formula
  desc "Game for git to guess who made which commit"
  homepage "https://github.com/jsomers/git-game"
  url "https://github.com/jsomers/git-game/archive/refs/tags/1.3.tar.gz"
  sha256 "6670c73c2ffe2bc2255566c88f26763100bf0b24a94d3fe10d255712d2a8809e"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "fd610b33bff9c4fde0a3357239efc78b9e040a67396714b3d79769bf30146671"
  end

  uses_from_macos "ruby"

  deny_network_access!

  def install
    bin.install "git-game"
  end

  test do
    system "git", "game", "help"
  end
end
