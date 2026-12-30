class Ada < Formula
  desc "Headless coding agent for editors, shells and CI"
  homepage "https://ada.agi.li/"
  url "https://github.com/miantiao-me/ada/archive/refs/tags/v2.3.2.tar.gz"
  sha256 "1bfd9caf7461005605653d5e419380d08d10d6e0f4011cc6de8f54e141868825"
  license "MIT"
  head "https://github.com/miantiao-me/ada.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "0da260d480be217a73e22650a99b55877427c197d6c001a7d988d415fb3056be"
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
