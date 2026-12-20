class AstBro < Formula
  desc "Fast AST-based code navigation, search, rewrite, and log squeezing"
  homepage "https://github.com/aeroxy/ast-bro"
  url "https://github.com/aeroxy/ast-bro/archive/refs/tags/4.12.0.tar.gz"
  sha256 "833b367f4b70d28e3adefcf990e217e17f90af4c0feaf02768a9bba50a81b843"
  license "MIT"
  head "https://github.com/aeroxy/ast-bro.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "4555a0bfb627c5d403ad8ddf5de65db747de2ac27c5fb36b14b526f0a5d444ac"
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
    (testpath/"hello.rs").write <<~RUST
      pub struct Greeter;

      impl Greeter {
        pub fn greet(&self) -> String {
          String::from("hi")
        }
      }
    RUST

    assert_match "pub fn greet(&self) -> String  L4-6", shell_output("#{bin}/ast-bro map hello.rs")
    assert_match 'String::from("hi")', shell_output("#{bin}/sb show hello.rs greet")
  end
end
