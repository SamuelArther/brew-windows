class Proxify < Formula
  desc "Portable proxy for capturing, manipulating, and replaying HTTP/HTTPS traffic"
  homepage "https://projectdiscovery.io"
  url "https://github.com/projectdiscovery/proxify/archive/refs/tags/v0.0.18.tar.gz"
  sha256 "15528cf7fbec7617d4314e732ac6d9ef541446babe141e845b36b4c29fd1a23c"
  license "MIT"
  head "https://github.com/projectdiscovery/proxify.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "9a806ecc9eb1ebfca2f432e82c8ed0d40d9b69ca904ce791cb998b69c5d631f7"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ldflags = "-X github.com/projectdiscovery/proxify/internal/runner.version=v#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/proxify"
  end

  test do
    # Other commands start proxify, which causes Homebrew CI to time out
    assert_match version.to_s, shell_output("#{bin}/proxify -version 2>&1")
    assert_match "given config file 'brew' does not exist", shell_output("#{bin}/proxify -config brew 2>&1", 1)
  end
end
