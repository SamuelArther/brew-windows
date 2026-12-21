class Libzzip < Formula
  desc "Library providing read access on ZIP-archives"
  homepage "https://github.com/gdraheim/zziplib"
  url "https://github.com/gdraheim/zziplib/archive/refs/tags/v0.13.81.tar.gz"
  sha256 "264f3d07d66fa32b2d18918c85de702242913970f3bdfaa349d13b0ebf9b3976"
  license any_of: ["LGPL-2.0-or-later", "MPL-1.1"]

  bottle do
    sha256 cellar: :any, x86_64_windows: "9241f8be4bc6c9b62fac91a6fabd32f8965c28a98f306846c8f4ea84d7176608"
  end

  depends_on "cmake" => :build
  depends_on "pkgconf" => :build

  uses_from_macos "python" => :build
  uses_from_macos "zip" => :test

  on_linux do
    depends_on "zlib-ng-compat"
  end

  # Fix missing PATH_MAX declaration on Linux
  patch do
    url "https://github.com/gdraheim/zziplib/commit/db75ed8a61e60625226ca7cb52a851f8e5cd2fd8.patch?full_index=1"
    sha256 "634cf1614f014421c9b9eb004fdbca9cf690040147dd19834ca121937cc3861e"
    type :unofficial
    resolves "https://github.com/gdraheim/zziplib/pull/201"
  end

  deny_network_access!

  def install
    args = %W[
      -DZZIPTEST=OFF
      -DZZIPSDL=OFF
      -DCMAKE_INSTALL_RPATH=#{rpath}
    ]
    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    (testpath/"README.txt").write("Hello World!")
    system "zip", "test.zip", "README.txt"
    assert_equal "Hello World!", shell_output("#{bin}/zzcat test/README.txt")
  end
end
