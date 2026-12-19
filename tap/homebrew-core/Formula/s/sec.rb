class Sec < Formula
  desc "Event correlation tool for event processing of various kinds"
  homepage "https://simple-evcorr.sourceforge.net/"
  url "https://github.com/simple-evcorr/sec/releases/download/2.9.5/sec-2.9.5.tar.gz"
  sha256 "94d2690a29058fa4e449f00c299ea93c18c3bc2c22fda6935054d4d9d62396e9"
  license "GPL-2.0-or-later"

  deny_network_access!

  bottle do
    sha256 cellar: :any, x86_64_windows: "e44dfa631aa53a7041315030d7fa4b93321cd2e3bfb643f2e2bff8afecc05e83"
  end

  def install
    bin.install "sec"
    man1.install "sec.man" => "sec.1"
  end

  test do
    system bin/"sec", "--version"
  end
end
