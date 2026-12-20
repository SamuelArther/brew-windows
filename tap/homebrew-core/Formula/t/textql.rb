class Textql < Formula
  desc "Execute SQL against structured text like CSV or TSV"
  homepage "https://dinedal.github.io/textql/"
  url "https://github.com/dinedal/textql/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "7c0adbfbc918ca3d2930cdb4aeb659470b3a5a880deebb370224f85f74d85fff"
  license all_of: [
    "MIT",
    "BSD-3-Clause", # sqlparser/
  ]

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "3c270b2bd188cd8123450f57a3af826f4b09a4128a5ce86c5689cbc328d58f65"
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
