class Spark < Formula
  desc "Sparklines for the shell"
  homepage "https://zachholman.com/spark/"
  url "https://github.com/holman/spark/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "d82aaa9eabe5f04cb87b08ed3116b56a8ab6f0394ca28fdb02f5165639a39cb8"
  license "MIT"

  deny_network_access!

  bottle do
    sha256 cellar: :any, x86_64_windows: "dcb837544f7be2bf3157dbbc9ea803571c4025f14b6614fd800a05a6c9f78f88"
  end

  def install
    bin.install "spark"
  end

  test do
    system bin/"spark"
  end
end
