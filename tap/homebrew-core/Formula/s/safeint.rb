class Safeint < Formula
  desc "Class library for C++ that manages integer overflows"
  homepage "https://github.com/dcleblanc/SafeInt"
  url "https://github.com/dcleblanc/SafeInt/archive/refs/tags/3.0.30.tar.gz"
  sha256 "aab29ea979302574e8fa61e6d9008c45c6b4208387faa3a64eabee2ea22241cf"
  license "MIT"
  compatibility_version 1
  head "https://github.com/dcleblanc/SafeInt.git", branch: "master"

  # The `GithubLatest` strategy is used here because upstream changed their
  # version numbering so that 3.0.26 follows 3.24.
  livecheck do
    url :stable
    regex(/v?(\d+(?:\.\d+)+[a-z]?)/i)
    strategy :github_latest
  end

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "62d1e2a8a1866d196ad1cccf9df4ad6caf85421d687de051a471c74ef785ccd7"
  end

  deny_network_access!

  def install
    include.install %w[
      SafeInt.hpp
      safe_math.h
      safe_math_impl.h
    ]
  end

  test do
    # Modified from:
    #   https://learn.microsoft.com/en-us/cpp/safeint/safeint-class?view=msvc-170#example
    (testpath/"test.cc").write <<~CPP
      #ifdef NDEBUG
      #undef NDEBUG
      #endif
      #include <assert.h>

      #include <SafeInt.hpp>

      int main() {
        int divisor = 3;
        int dividend = 6;
        int result;

        bool success = SafeDivide(dividend, divisor, result); // result = 2
        assert(result == 2);
        assert(success);

        success = SafeDivide(dividend, 0, result); // expect fail. result isn't modified.
        assert(result == 2);
        assert(!success);
      }
    CPP

    system ENV.cxx, "-std=c++17", "-I#{include}", "-o", "test", "test.cc"
    system "./test"
  end
end
