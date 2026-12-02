class RustfsCli < Formula
  desc "S3-compatible command-line client written in Rust"
  homepage "https://github.com/rustfs/cli"
  url "https://github.com/rustfs/cli/archive/refs/tags/v0.1.39.tar.gz"
  sha256 "668406d6bd7fd80e005e4cd09fca907ff1fb667ee74c209bd967a66080b97252"
  license "Apache-2.0"
  head "https://github.com/rustfs/cli.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "2b4d0a53b2d02ae3be53ed38a2ceee39e88200c4ac27150f4cd97b69b633d983"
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
