class Yeet < Formula
  desc "Packaging tool that lets you declare build instructions in JavaScript"
  homepage "https://github.com/TecharoHQ/yeet"
  url "https://github.com/TecharoHQ/yeet/archive/refs/tags/v0.14.0.tar.gz"
  sha256 "ce5a3844c86bd60c73f13b3afe441298837c9f89e4d43dbdd77dfa77fecc3dd8"
  license "MIT"
  head "https://github.com/TecharoHQ/yeet.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "f883ee6cd0fc37421d041cfb862ab10bc67d2358774836208eded10738eec674"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ldflags = %W[-X github.com/TecharoHQ/yeet.Version=#{version}]
    system "go", "build", *std_go_args(ldflags:), "./cmd/yeet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yeet -version")

    # Windows words ENOENT "The system cannot find the file specified".
    output = "open yeetfile.js: #{OS.windows? ? "The system cannot find the file specified" : "no such file or directory"}"
    assert_match output, shell_output("#{bin}/yeet 2>&1", 1)
  end
end
