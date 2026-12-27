class Loc < Formula
  desc "Count lines of code quickly"
  homepage "https://github.com/cgag/loc"
  url "https://github.com/cgag/loc/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "6f8cc9d430087275ad2a4debaeab72e93b3ffaf3a4b451b819d12be09666c3a6"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "4f7dd01bc58a08458f6e6d1e00248f3aa536068f0388c59138eb93d01d58595c"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    (testpath/"test.cpp").write <<~CPP
      #include <stdio.h>
      int main() {
        println("Hello World");
        return 0;
      }
    CPP
    system bin/"loc", "test.cpp"
  end
end
