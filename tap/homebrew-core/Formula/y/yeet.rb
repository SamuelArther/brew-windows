class Yeet < Formula
  desc "Packaging tool that lets you declare build instructions in JavaScript"
  homepage "https://github.com/TecharoHQ/yeet"
  url "https://github.com/TecharoHQ/yeet/archive/refs/tags/v0.16.0.tar.gz"
  sha256 "16926a51914cacbdeab38b766f189a14ea46cab305f2c30b8be3f4293dd1564b"
  license "MIT"
  head "https://github.com/TecharoHQ/yeet.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "30dd82a3bcc081c440257ba16a118a00fa5ea9cf7c19e83bc786c1af3b7c2e38"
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
