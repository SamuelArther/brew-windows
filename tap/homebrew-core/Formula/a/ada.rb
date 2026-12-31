class Ada < Formula
  desc "Headless agent for terminals, editors and CI"
  homepage "https://ada.agi.li/"
  url "https://github.com/miantiao-me/ada/archive/refs/tags/v2.3.4.tar.gz"
  sha256 "4bac5318661e94dc6ea2eb0c92cf11001d26dd61e46c31828edca569101e8944"
  license "MIT"
  head "https://github.com/miantiao-me/ada.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "c7a6680627b81924dfc85f2deb884e31b831ca07566c32e912e626588569714f"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "make", "build", "VERSION=#{version}", "OUTPUT=#{bin}/ada"
  end

  test do
    ENV["ADA_OFFLINE"] = "1"
    request = <<~JSON
      {"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":2}}
    JSON
    result = JSON.parse(pipe_output("#{bin}/ada acp", request, 0)).fetch("result")
    assert_equal 2, result.fetch("protocolVersion")
    assert_equal version.to_s, result.dig("info", "version")
  end
end
