class Umple < Formula
  desc "Modeling tool/programming language that enables Model-Oriented Programming"
  homepage "https://cruise.umple.org/umple/"
  url "https://github.com/umple/umple/releases/download/v1.38.1/umple-1.38.1.9144.b5290eeda.jar"
  sha256 "9a1e320aa2cdb0810eadc01716564947ebb9b04658d3143fcb92d962ebfcac45"
  license "MIT"
  version_scheme 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "9be8daf74b31d98b3e2bb43490139d932e7573153956a4f2aa941bcf81a78f6c"
  end

  no_autobump! because: :incompatible_version_format

  depends_on "openjdk"

  deny_network_access!

  def install
    filename = File.basename(stable.url)

    libexec.install filename
    bin.write_jar_script libexec/filename, "umple"
  end

  test do
    (testpath/"test.ump").write("class X{ a; }")
    system bin/"umple", "test.ump", "-c", "-"
    assert_path_exists testpath/"X.java"
    assert_path_exists testpath/"X.class"
  end
end
