class Leaps < Formula
  desc "Collaborative web-based text editing service written in Golang"
  homepage "https://github.com/jeffail/leaps"
  url "https://github.com/Jeffail/leaps/archive/refs/tags/v0.9.1.tar.gz"
  sha256 "8335e2a939ac5928a05f71df4014529b5b0f2097152017d691a0fb6d5ae27be4"
  license "MIT"
  head "https://github.com/jeffail/leaps.git", branch: "master"

  deprecate! date: "2026-07-17", because: :unmaintained
  disable! date: "2027-01-17", because: :unmaintained

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "d0f7aebb7d4c0e446462f9afd48dd14978cecb6fa02af10317ae6129b021c545"
  end

  depends_on "go" => :build

  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args, "./cmd/leaps"
  end

  test do
    port = ":#{free_port}"

    with_test_process(bin/"leaps", "-address", port, signal: "HUP") do
      # Give the server some time to start serving
      sleep(1)

      # Check that the server is responding correctly
      assert_match "You are alone", shell_output("curl -o- http://localhost#{port}")
    end
  end
end
