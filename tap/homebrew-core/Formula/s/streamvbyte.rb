class Streamvbyte < Formula
  desc "Fast integer compression in C"
  homepage "https://fast-pack.github.io/streamvbyte/"
  url "https://github.com/fast-pack/streamvbyte/archive/refs/tags/v3.2.3.tar.gz"
  sha256 "baf4adb2b4b6ea574bcde17fde88fbcff9408a89add757ab56c8fb6f3c774533"
  license "Apache-2.0"
  head "https://github.com/fast-pack/streamvbyte.git", branch: "master"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "90d8e39c7b72d4e1cadc0af49051f21d70441d0e93346a6528b3bbf21e93ba96"
  end

  depends_on "cmake" => :build

  deny_network_access!

  def install
    # Skip downloading CPM which we don't need
    inreplace "CMakeLists.txt", "include(cmake/CPM.cmake)", ""

    system "cmake", "-S", ".", "-B", "build", "-DCMAKE_POLICY_VERSION_MINIMUM=3.5", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"

    pkgshare.install "examples/example.c"
  end

  test do
    system ENV.cc, pkgshare/"example.c", "-I#{include}", "-L#{lib}", "-lstreamvbyte", "-o", "test"
    system testpath/"test"
  end
end
