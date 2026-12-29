class AstBro < Formula
  desc "Fast AST-based code navigation, search, rewrite, and log squeezing"
  homepage "https://github.com/aeroxy/ast-bro"
  url "https://github.com/aeroxy/ast-bro/archive/refs/tags/4.14.0.tar.gz"
  sha256 "e742886b5c9052dca51872a85582ac7b02cf30c4655cd857743e4fe9da208396"
  license "MIT"
  head "https://github.com/aeroxy/ast-bro.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "2be5eff9f8e3ae7be0b404b8d919c448ae95eb1289a71cae7ffd965703a10b3c"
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
