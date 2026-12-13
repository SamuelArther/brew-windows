class GithubKeygen < Formula
  desc "Bootstrap GitHub SSH configuration"
  homepage "https://github.com/dolmen/github-keygen"
  url "https://github.com/dolmen/github-keygen/archive/refs/tags/v1.401.tar.gz"
  sha256 "0feb346de7927a3bcacadf2122b333041bb7b21b8262230265dc49a2d0f0b7ef"
  license "GPL-3.0-or-later"
  head "https://github.com/dolmen/github-keygen.git", branch: "release"

  bottle do
    sha256 cellar: :any, x86_64_windows: "88bbf7aba2fa2e8ce02a576510e9ebe2c67fea01e9171a8fc2aa8d27f512d719"
  end

  uses_from_macos "perl"

  deny_network_access!

  def install
    bin.install "github-keygen"
  end

  test do
    system bin/"github-keygen"
  end
end
