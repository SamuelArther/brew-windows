class Overdrive < Formula
  desc "Bash script to download mp3s from the OverDrive audiobook service"
  homepage "https://github.com/chbrown/overdrive"
  url "https://github.com/chbrown/overdrive/archive/refs/tags/2.4.1.tar.gz"
  sha256 "accc3ec4dab889f6bc003970be102ca7c85290b6516f71c8394e61946fb28860"
  license "MIT"
  revision 1
  head "https://github.com/chbrown/overdrive.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e5aa54b6d21ef5fa138b294c5f434e1e3f8c033a70c2a710ccb34911a50534d0"
  end

  uses_from_macos "libxml2" => :no_linkage # for xmllint
  uses_from_macos "openssl" => :no_linkage # for openssl (non keg-only)

  on_linux do
    depends_on "util-linux" => :no_linkage # for uuidgen
  end

  deny_network_access!

  def install
    bin.install "overdrive.sh" => "overdrive"
  end

  test do
    # A full run would require an authentic file, which can only be used once
    assert_match "Specified media file does not exist",
      shell_output("#{bin}/overdrive download fake_file.odm 2>&1", 2)
  end
end
