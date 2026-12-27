class GooseLang < Formula
  desc "Systems programming language with flat, pointer-free data structures"
  homepage "https://aardappel.github.io/goose/"
  url "https://github.com/aardappel/goose/archive/refs/tags/v2026.7.tar.gz"
  sha256 "9d10ec2aec8ca45dc22c774abe49b0e73104df47d94cd69178a13d4de09770bc"
  license all_of: ["Apache-2.0", "LGPL-2.0-or-later"]
  head "https://github.com/aardappel/goose.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "215aed8f91e469aedf01b91bc0b25d237b592d1b5c918d555a83b7da95655157"
  end

  depends_on "cmake" => :build

  conflicts_with "goose", "block-goose-cli", because: "both install `goose` binaries"

  # Fix build with the macOS 15 SDK, which lacks `std::jthread`.
  patch do
    url "https://github.com/aardappel/goose/commit/e1143dfb8a69749866123b926d0c31ae4939627f.patch?full_index=1"
    sha256 "4f28b17d8cf80ce41c584b7735871c481143d405d324156e4db05a2db88081a3"
    type :unofficial
    resolves "https://github.com/aardappel/goose/pull/653"
  end

  deny_network_access!

  def install
    # The compiler looks beside its own binary first, then at these paths instead of the build tree.
    args = %W[
      -DGOOSE_VERSION=v#{version}
      -DGOOSE_STDLIB_PATH=#{pkgshare}/stdlib
      -DGOOSE_TCC_LIB_PATH=#{libexec}/tcclib
    ]
    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"

    bin.install "build/goose"
    libexec.install "build/tcclib"
    pkgshare.install "stdlib", "samples"
    doc.install Dir["docs/*.md"]

    (man1/"goose.1").write Utils.safe_popen_read(bin/"goose", "help", "--man")
    generate_completions_from_executable(bin/"goose", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/goose version")

    (testpath/"hello.goose").write <<~GOOSE
      fn square(x: i64) -> i64 { return x * x; }

      fn main() {
          var t = 0;
          for x in [1, 2, 3, 4] { t += square(x); }
          print("hello goose ", t);
      }
    GOOSE
    assert_equal "hello goose 30", shell_output("#{bin}/goose hello.goose").strip
  end
end
