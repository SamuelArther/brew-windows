class Comtrya < Formula
  desc "Configuration and dotfile management tool"
  homepage "https://comtrya.dev"
  url "https://github.com/comtrya/comtrya/archive/refs/tags/v0.13.0.tar.gz"
  sha256 "b2a7cc1b599a63bd9d47c518290019ed9529dc571763910a27e3bd1f73e80c79"
  license "MIT"
  head "https://github.com/comtrya/comtrya.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "627729d9bdc5f8d67874512a10faae944332de669da9e4b45bc6f65516b5b0f8"
  end

  depends_on "rust" => :build

  resource "testmanifest", :test do
    url "https://raw.githubusercontent.com/comtrya/comtrya/refs/heads/main/examples/onlyvariants/main.yaml"
    sha256 "0715e12cbbb95c8d6c36bb02ae4b49f9fa479e2f28356b8c1f3b5adfb000b93f"
  end

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "app")

    generate_completions_from_executable(bin/"comtrya", "gen-completions")
  end

  test do
    assert_match "comtrya #{version}", shell_output("#{bin}/comtrya --version")

    resource("testmanifest").stage do
      system bin/"comtrya", "-d", "main.yaml", "apply"
    end
  end
end
