class RustfsCli < Formula
  desc "S3-compatible command-line client written in Rust"
  homepage "https://github.com/rustfs/cli"
  url "https://github.com/rustfs/cli/archive/refs/tags/v0.1.40.tar.gz"
  sha256 "a91c461bcb48e0d47c004004e500c35a1940ef5136c6d083c62b893105e505b7"
  license "Apache-2.0"
  head "https://github.com/rustfs/cli.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "8026fbd0971b22c5c6e9d33bdf64cf23180c69f10f44dfa9cc7822e9031d7b18"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/cli")
    generate_completions_from_executable(bin/"rc", "completions", shells: [:bash, :zsh, :fish, :pwsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rc --version")
    assert_match "Alias 'test' configured successfully", shell_output("#{bin}/rc alias set --anonymous test http://localhost:9000")
    list = JSON.parse shell_output("#{bin}/rc alias list --json")
    assert_equal "test", list["aliases"][0]["name"]
    assert_equal "http://localhost:9000", list["aliases"][0]["endpoint"]
    assert_equal "anonymous", list["aliases"][0]["auth_mode"]
  end
end
