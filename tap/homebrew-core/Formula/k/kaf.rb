class Kaf < Formula
  desc "Modern CLI for Apache Kafka"
  homepage "https://github.com/birdayz/kaf"
  url "https://github.com/birdayz/kaf/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "5e060aa5843aacd513733b4feb384de45711abf838c298eb646c6aab5c9ac1ab"
  license "Apache-2.0"
  head "https://github.com/birdayz/kaf.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "163b562b8bfff2c42a95f92e85ba89c0917f7c5446bb1ad9f5433b24c347c4f4"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/kaf-cli")

    system bin/"kaf", "generate", "man", man1
    generate_completions_from_executable(bin/"kaf", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kaf --version")

    system bin/"kaf", "config", "add-cluster", "local", "-b", "localhost:9092"
    system bin/"kaf", "config", "use-cluster", "local"
    assert_equal "local\n", shell_output("#{bin}/kaf config current-context")
  end
end
