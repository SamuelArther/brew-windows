class Spark < Formula
  desc "Sparklines for the shell"
  homepage "https://zachholman.com/spark/"
  url "https://github.com/holman/spark/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "a81c1bc538ce8e011f62264fe6f33d28042ff431b510a6359040dc77403ebab6"
  license "MIT"

  deny_network_access!

  bottle do
    sha256 cellar: :any, x86_64_windows: "2f0cb3c5ca80c94c66c82dea2371d314dd7971463d390fe2b3032b9813943eed"
  end

  def install
    bin.install "spark"
  end

  test do
    system bin/"spark"
  end
end
