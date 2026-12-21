class Wego < Formula
  desc "Weather app for the terminal"
  homepage "https://github.com/schachmat/wego"
  url "https://github.com/schachmat/wego/archive/refs/tags/3.0.1.tar.gz"
  sha256 "5ee182f9a821f148a9e810c442bfe6f082276dc65e48782eb1d8e74c0f6ab234"
  license "ISC"
  head "https://github.com/schachmat/wego.git", branch: "master"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "a65846ed04d3dffb85834dec4391bb1c9727e0da0a1decee3fd144e53c2b5e5c"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args
  end

  test do
    ENV["WEGORC"] = testpath/".wegorc"
    assert_match(/no .*API key specified./, shell_output("#{bin}/wego 2>&1", 1))
  end
end
