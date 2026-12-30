class Yeet < Formula
  desc "Packaging tool that lets you declare build instructions in JavaScript"
  homepage "https://github.com/TecharoHQ/yeet"
  url "https://github.com/TecharoHQ/yeet/archive/refs/tags/v0.15.0.tar.gz"
  sha256 "2d411cdae1dbf44ab851e2c7d3a94fd53ba1b8c8bec24696ba08f31a72aa30ca"
  license "MIT"
  head "https://github.com/TecharoHQ/yeet.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "bacc73feda847b8893cf02d2416c4efdec52618d61e05b87df3a2376e2c49472"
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
