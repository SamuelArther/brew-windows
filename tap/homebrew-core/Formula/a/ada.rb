class Ada < Formula
  desc "Headless coding agent for editors, shells and CI"
  homepage "https://ada.agi.li/"
  url "https://github.com/miantiao-me/ada/archive/refs/tags/v2.3.1.tar.gz"
  sha256 "9fee53f6c04c08f6970649f683fd95029c2a045bf39371a52f8aed938d706c0d"
  license "MIT"
  head "https://github.com/miantiao-me/ada.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "469d243c3553dc4eecc3a8705945ac55f04a5fa04872f92ae915d5725f4cc3d0"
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
