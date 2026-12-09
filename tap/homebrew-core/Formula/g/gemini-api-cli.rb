class GeminiApiCli < Formula
  desc "CLI for Gemini models, media generation, and managed agents"
  homepage "https://github.com/google-gemini/gemini-api-cli"
  url "https://github.com/google-gemini/gemini-api-cli/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "cd56ebeabd798f95c39950f20d3a84d20dd4d0116abfd2d84af3649662682b65"
  license "Apache-2.0"
  head "https://github.com/google-gemini/gemini-api-cli.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "5b3511135ad3670e8d7f9f1a5bb6f0c9edb96e488f7bda59cf0d5a9441a87b9e"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ldflags = %W[
      -X main.version=#{version}
      -X main.buildTime=#{time.iso8601}
    ]
    system "go", "build", *std_go_args(output: bin/"gemini-api", ldflags:), "./cmd/gemini-api"

    generate_completions_from_executable(bin/"gemini-api", shell_parameter_format: :cobra)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gemini-api version")

    ENV["GEMINI_API_KEY"] = "test-key"
    ENV["GEMINI_NO_KEYRING"] = "1"
    output = shell_output("#{bin}/gemini-api generate 'Hello from Homebrew' --dry-run --output-format json")
    json = JSON.parse(output)
    assert json["dry_run"]
    assert_equal "POST", json.dig("request", "method")
    assert_equal "Hello from Homebrew", json.dig("request", "body", "input")
  end
end
