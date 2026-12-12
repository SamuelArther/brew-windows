class Slugify < Formula
  desc "Convert filenames and directories to a web friendly format"
  homepage "https://github.com/JabberLabs/slugify"
  url "https://github.com/JabberLabs/slugify/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "f6873b062119d3eaa7d89254fc6e241debf074da02e3189f12e08b372af096e5"
  license "MIT"
  head "https://github.com/JabberLabs/slugify.git", branch: "master"

  deny_network_access!

  bottle do
    sha256 cellar: :any, x86_64_windows: "04e956046120174e267049cf5548d53bc328dffc3be97ba8174977b99daa975b"
  end

  def install
    bin.install "slugify"
    man1.install "slugify.1"
  end

  test do
    system bin/"slugify", "-n", "dry_run.txt"
  end
end
