class Linecast < Formula
  include Language::Python::Virtualenv

  desc "Weather, tides, the sun, the moon, and maps, drawn for the terminal"
  homepage "https://github.com/ashuttl/linecast"
  url "https://files.pythonhosted.org/packages/b9/e7/84c1fc418cfa1e6aa346aeb366dd1d6469cfe1d03b6b9d1b526701dbbcfa/linecast-2.16.0.tar.gz"
  sha256 "9c2e742fe0db4129f1d63c23054433ce78a56b0bd0f8648a398961366b8377fa"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "afe5c6e2b6610b87fd19e88dd9f1fa0f41bf0861d70380b50be5de3b2cc43160"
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
