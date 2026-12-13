class Sleepytoken < Formula
  desc "Schedule overnight tasks for AI coding agents"
  homepage "https://github.com/erkamyaman/sleepytoken"
  url "https://github.com/erkamyaman/sleepytoken/archive/refs/tags/v1.0.4.tar.gz"
  sha256 "40e7d894f898202a9d5b17a0b7989c7339f063ebf58450450489a12e28cafb7e"
  license "MIT"
  head "https://github.com/erkamyaman/sleepytoken.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "0b3b22049b245cf4e68e2cbc3e58e555f5f2c98bfdbe88c55339e7f613636fea"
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
    assert_match version.to_s, shell_output("#{bin}/sleepytoken --version")

    ENV["SLEEPYTOKEN_HOME"] = testpath
    system bin/"sleepytoken", "pin", "Review the changelog"
    assert_equal "- Review the changelog\n", (testpath/"queue.md").read
  end
end
