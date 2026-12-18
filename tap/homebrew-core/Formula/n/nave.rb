class Nave < Formula
  desc "Virtual environments for Node.js"
  homepage "https://github.com/isaacs/nave"
  url "https://github.com/isaacs/nave/archive/refs/tags/v3.6.0.tar.gz"
  sha256 "cc937df878455f4f96f6ebc3d2e7ba6c5488582dc33fdf99eed9523377d7952f"
  license "BlueOak-1.0.0"
  head "https://github.com/isaacs/nave.git", branch: "main"

  allow_network_access! :test

  bottle do
    sha256 cellar: :any, x86_64_windows: "7ac8f0bbee69695e8c679031afd3e2165ec5f40e59b54aecd46ac0ad707b09cc"
  end

  def install
    bin.install "nave.sh" => "nave"
  end

  test do
    assert_match "0.10.30", shell_output("#{bin}/nave ls-remote")
  end
end
