class Linecast < Formula
  include Language::Python::Virtualenv

  desc "Weather, tides, the sun, the moon, and maps, drawn for the terminal"
  homepage "https://github.com/ashuttl/linecast"
  url "https://files.pythonhosted.org/packages/39/ad/0c8a3c6032a12d2690529b4911da58ff67083e62f1982183d200913fd915/linecast-2.15.0.tar.gz"
  sha256 "cddb3cf5ef77374bc1b46a6ec021276bc2d2bfe5f4f5a36186f7b84b85074c90"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "f25ec2c5797f3fb5252820f4dda8f398548663856886067f01b4380be1da6621"
  end

  depends_on "python@3.15"

  allow_network_access! :build

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/linecast --version")

    output = shell_output("#{bin}/linecast sunshine --location 43.657,-70.258 --json")
    assert_match '"schema": 1', output
    assert_match '"sunrise":', output
    assert_match '"sunset":', output
  end
end
