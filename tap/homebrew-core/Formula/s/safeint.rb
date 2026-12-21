class Safeint < Formula
  desc "Class library for C++ that manages integer overflows"
  homepage "https://github.com/dcleblanc/SafeInt"
  url "https://github.com/dcleblanc/SafeInt/archive/refs/tags/3.0.29.tar.gz"
  sha256 "0202f9d7563ee6d5de373fc9a542108fa3044cc080416d7bed1b922cc219f7a3"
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
    sha256 cellar: :any_skip_relocation, x86_64_windows: "95d59bca89fdacac454a63517a3c2497e603e89508751ee74dcd6f4c39a576bb"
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
