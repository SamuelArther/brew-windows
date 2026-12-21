class Textql < Formula
  desc "Execute SQL against structured text like CSV or TSV"
  homepage "https://dinedal.github.io/textql/"
  url "https://github.com/dinedal/textql/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "314dcb34b9845753f650efd1f4a75e8541b9698b6b16a3f30acc7e8e3bf720fd"
  license all_of: [
    "MIT",
    "BSD-3-Clause", # sqlparser/
  ]

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "f42d33ca7d66ad713ddc138c80f9ffe5fd883cb1fb03ff18602812766a0edc4a"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ENV["CGO_ENABLED"] = "1" if OS.linux? && Hardware::CPU.arm?
    system "go", "build", *std_go_args
    man1.install "man/textql.1"
  end

  test do
    assert_equal "3\n",
      pipe_output("#{bin}/textql -sql 'select count(*) from stdin'", "a\nb\nc\n")
  end
end
