class Alejandra < Formula
  desc "Command-line tool for formatting Nix Code"
  homepage "https://alejandra.kamadorueda.com/"
  url "https://github.com/kamadorueda/alejandra/archive/refs/tags/6.0.1.tar.gz"
  sha256 "48155e5056eac93d5c25f92ef9668f3334f52ddb49fb7d688f7b6f2155076a18"
  license "Unlicense"
  head "https://github.com/kamadorueda/alejandra.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "913940a7e7998b37a56bc07af07b2a34bb4e216fd96fa6dd72622305ef7547f6"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "src/alejandra_cli")
  end

  test do
    assert_equal "Alejandra #{version}", shell_output("#{bin}/alejandra --version").chomp

    ENV["LC_ALL"] = "en_US.UTF-8"
    input_nix = "{description=\"Demo\";outputs={self}:{};}"
    output_nix = "{\n  description = \"Demo\";\n  outputs = {self}: {};\n}"

    (testpath/"alejandra_test.nix").write input_nix
    system bin/"alejandra", "alejandra_test.nix"
    assert_equal output_nix, (testpath/"alejandra_test.nix").read.strip
  end
end
