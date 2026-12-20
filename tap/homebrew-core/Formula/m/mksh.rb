class Mksh < Formula
  desc "MirBSD Korn Shell"
  homepage "https://mbsd.evolvis.org/mksh.htm"
  url "https://mbsd.evolvis.org/MirOS/dist/mir/mksh/mksh-R59c.tgz"
  mirror "https://deb.debian.org/debian/pool/main/m/mksh/mksh_59c.orig.tar.gz"
  version "59c"
  sha256 "77ae1665a337f1c48c61d6b961db3e52119b38e58884d1c89684af31f87bc506"
  license "MirOS"

  livecheck do
    url "https://mbsd.evolvis.org/MirOS/dist/mir/mksh/"
    regex(/href=.*?mksh-R?(\d+[a-z]?)\.t/i)
  end

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "bcd29b6df122e155aa821ca0a639d73e5f875acc2cc4be9a21ab1641b5d41d62"
  end

  deny_network_access!

  def install
    system "sh", "./Build.sh", "-r"
    bin.install "mksh"
    man1.install "mksh.1"
  end

  test do
    assert_equal "honk",
      shell_output("#{bin}/mksh -c 'echo honk'").chomp
  end
end
