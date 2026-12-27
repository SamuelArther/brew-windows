class FudAi < Formula
  desc "Calorie tracker for your browser and terminal, with your own AI"
  homepage "https://www.fud-ai.app/"
  url "https://github.com/apoorvdarshan/fud-ai/releases/download/computer-v2.3.0/fud-ai-2.3.0-source.tar.gz"
  sha256 "e4f5b5dcfdc41b5b545647de6bf8ad5f450ade1f31d1cada95fea8ccd6c546ec"
  license "MIT"

  livecheck do
    url :stable
    regex(/^computer-v(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "90ad5cd08f57414d0a01d1e39440afd9e8ba37eea3305942aaa64bcbc069c525"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  uses_from_macos "sqlite"

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    ENV["LIBSQLITE3_SYS_USE_PKG_CONFIG"] = "1"

    system "cargo", "install", *std_cargo_args(path: "crates/cli")
    generate_completions_from_executable(bin/"fud-ai", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fud-ai --version")

    requests = <<~JSON
      {"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-11-25","capabilities":{},"clientInfo":{"name":"brew","version":"1"}}}
      {"jsonrpc":"2.0","method":"notifications/initialized"}
      {"jsonrpc":"2.0","id":2,"method":"tools/list"}
    JSON
    assert_match "log_meal", pipe_output(bin/"fud-ai", requests, 0)
  end
end
