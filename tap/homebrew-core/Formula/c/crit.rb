class Crit < Formula
  desc "Your feedback loop with the agent: review plans and code locally"
  homepage "https://crit.md/"
  url "https://github.com/tomasz-tomczyk/crit/archive/refs/tags/v0.26.0.tar.gz"
  sha256 "54dbfb34de413abfa654949c6c9574b5cd5962ea09174adaff430f565c38c414"
  license "MIT"
  head "https://github.com/tomasz-tomczyk/crit.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "38e4c55d1c8337273dbb15b261eeb3d2bd0826a31fb2d36f9c7beefaab60f8dd"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    build_date = time.iso8601[0, 10]
    ldflags = %W[
      -X main.version=#{version}
      -X main.commit=brew
      -X main.date=#{build_date}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/crit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/crit --version")

    (testpath/"hello.md").write("# Hello\n")
    system bin/"crit", "comment", "-o", testpath, "hello.md:1", "looks good"

    assert_path_exists testpath/"reviews"
  end
end
