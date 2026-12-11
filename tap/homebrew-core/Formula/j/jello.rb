class Jello < Formula
  include Language::Python::Virtualenv

  desc "Filter JSON and JSON Lines data with Python syntax"
  homepage "https://github.com/kellyjonbrazil/jello"
  url "https://files.pythonhosted.org/packages/be/2a/e4a7db1c795ec7e3f85de817c7dd2cacbaddc907101c7ef523a34510bea9/jello-2.1.0.tar.gz"
  sha256 "62913fa88a5a30029bf5ba518d0734b4fdb58549651e78cff39bb2152a8e010e"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "865ec6cbf5526ad3e18cf645ac290a8d021015993168cc14bd72839be2f1d51a"
  end

  depends_on "python@3.15"

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
  end

  allow_network_access! :build

  def install
    virtualenv_install_with_resources
    man1.install "man/jello.1"
  end

  test do
    assert_equal "1\n", pipe_output("#{bin}/jello _.foo", "{\"foo\":1}")
  end
end
