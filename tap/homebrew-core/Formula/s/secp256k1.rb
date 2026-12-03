class Secp256k1 < Formula
  desc "Optimized C library for EC operations on curve secp256k1"
  homepage "https://github.com/bitcoin-core/secp256k1"
  url "https://github.com/bitcoin-core/secp256k1/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "eb52b0e9239dff7dc26be5f9623567141b8720ec47da29eb3c1e0a660d17c8bb"
  license "MIT"
  compatibility_version 1

  bottle do
    sha256 cellar: :any, x86_64_windows: "de3a0bc6a51284ab097a943d0afc779bd70f8237d5600713651df2321fd538ee"
  end

  depends_on "cmake" => :build

  deny_network_access!

  def install
    args = %w[
      -DSECP256K1_BUILD_BENCHMARK=OFF
      -DSECP256K1_BUILD_EXHAUSTIVE_TESTS=OFF
      -DSECP256K1_BUILD_TESTS=OFF
      -DSECP256K1_ENABLE_MODULE_ECDH=ON
      -DSECP256K1_ENABLE_MODULE_ELLSWIFT=ON
      -DSECP256K1_ENABLE_MODULE_EXTRAKEYS=ON
      -DSECP256K1_ENABLE_MODULE_MUSIG=ON
      -DSECP256K1_ENABLE_MODULE_RECOVERY=ON
      -DSECP256K1_ENABLE_MODULE_SCHNORRSIG=ON
      -DSECP256K1_ENABLE_MODULE_SILENTPAYMENTS=ON
    ]
    system "cmake", "-S", ".", "-B", "build", "-DBUILD_SHARED_LIBS=ON", *args, *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"

    system "cmake", "-S", ".", "-B", "build-static", "-DBUILD_SHARED_LIBS=OFF", *args, *std_cmake_args
    system "cmake", "--build", "build-static"
    lib.install "build-static/lib/libsecp256k1.a"
  end

  test do
    (testpath/"test.c").write <<~C
      #include <secp256k1.h>
      int main() {
        secp256k1_context* ctx = secp256k1_context_create(SECP256K1_CONTEXT_NONE);
        secp256k1_context_destroy(ctx);
        return 0;
      }
    C
    system ENV.cc, "test.c",
                   "-L#{lib}", "-lsecp256k1",
                   "-o", "test"
    system "./test"
  end
end
