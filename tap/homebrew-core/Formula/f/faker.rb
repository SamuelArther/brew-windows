class Faker < Formula
  include Language::Python::Virtualenv

  desc "Python-based fake data generator"
  homepage "https://faker.readthedocs.io"
  url "https://github.com/joke2k/faker/archive/refs/tags/v40.83.0.tar.gz"
  sha256 "efb2d7be71fa614af12ec0b791a729810607708c11f549d5c761f61f57691129"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "f41671a0fc79a92d1dc962ed4bffdd9589d58bd029558830998cee050bf23107"
  end

  depends_on "python@3.15"

  allow_network_access! :build

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "{'ssn': '150-19-7120', 'name': 'Christian Blake'}",
                 shell_output("#{bin}/faker --seed 12345 profile ssn,name")
  end
end
