class Dnsweaver < Formula
  desc "Automatic DNS records for containers, VMs and clusters"
  homepage "https://maxfield-allison.github.io/dnsweaver/"
  url "https://github.com/maxfield-allison/dnsweaver/archive/refs/tags/v3.7.1.tar.gz"
  sha256 "41cc3ea793874eb526acf79d675211ab5f1a05f20c6311232287116b6c5c4042"
  license "MIT"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "32e79a9f2d1b3a2958764eca9e96ac8dc89abe3584fcd5219c248c3efff1fabe"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ldflags = %W[
      -X main.Version=v#{version}
      -X main.BuildDate=#{time.iso8601}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/dnsweaver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dnsweaver --version")

    # With no provider configured, validation must fail and say why.
    output = shell_output("#{bin}/dnsweaver --validate 2>&1", 1)
    assert_match "no providers configured", output
  end
end
