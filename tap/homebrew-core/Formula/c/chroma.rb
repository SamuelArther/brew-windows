class Chroma < Formula
  desc "General purpose syntax highlighter in pure Go"
  homepage "https://github.com/alecthomas/chroma"
  url "https://github.com/alecthomas/chroma/archive/refs/tags/v3.1.0.tar.gz"
  sha256 "db9377124fb47de9b57335ad754012c8a589a9959dff0e1e7f4853433d4798c0"
  license "MIT"
  head "https://github.com/alecthomas/chroma.git", branch: "master"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "725a92bf097db2b3553e7bc847d1f34c3a80bf4a3ba9ac9698cba0baf7049a8c"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download", "-C", "cmd/chroma"
  end

  def install
    cd "cmd/chroma" do
      system "go", "build", *std_go_args
    end
  end

  test do
    json_output = JSON.parse(shell_output("#{bin}/chroma --json #{test_fixtures("test.diff")}"))
    assert_equal "GenericHeading", json_output[0]["type"]
  end
end
