class Simde < Formula
  desc "Implementations of SIMD intrinsics for systems which don't natively support them"
  homepage "https://simd-everywhere.github.io/blog/"
  url "https://github.com/simd-everywhere/simde/archive/refs/tags/v0.8.4.tar.gz"
  sha256 "922bd25ef695f5e518418170c9b91f14255eee9216447d63bc2bb61d92d39cd0"
  license "MIT"
  compatibility_version 1
  head "https://github.com/simd-everywhere/simde.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "d7d76ee9ed22917e59355a604fcf402035807e073fb617424089fc0f611ee8f1"
  end

  depends_on "meson" => :build
  depends_on "ninja" => :build

  deny_network_access!

  def install
    system "meson", "setup", "build", *std_meson_args, "-Dtests=false"
    system "meson", "compile", "-C", "build", "--verbose"
    system "meson", "install", "-C", "build"
  end

  test do
    (testpath/"test.c").write <<~C
      #include <assert.h>
      #include <simde/arm/neon.h>
      #include <simde/x86/sse2.h>

      int main() {
        int64_t a = 1, b = 2;
        assert(simde_vaddd_s64(a, b) == 3);
        simde__m128i z = simde_mm_setzero_si128();
        simde__m128i v = simde_mm_undefined_si128();
        v = simde_mm_xor_si128(v, v);
        assert(simde_mm_movemask_epi8(simde_mm_cmpeq_epi8(v, z)) == 0xFFFF);
        return 0;
      }
    C

    system ENV.cc, "test.c", "-o", "test"
    system "./test"
  end
end
