class Faker < Formula
  include Language::Python::Virtualenv

  desc "Python-based fake data generator"
  homepage "https://faker.readthedocs.io"
  url "https://github.com/joke2k/faker/archive/refs/tags/v40.69.0.tar.gz"
  sha256 "4fa2be88d1adbf12b8e521d31e8a5edceb38f78a0e44eb653a61d9ec317c177b"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "a9ac621a2b15527913d2143b4181bcffbf70c3266004016907fc0ee6f96590db"
  end

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "{'ssn': '150-19-7120', 'name': 'Christian Blake'}",
                 shell_output("#{bin}/faker --seed 12345 profile ssn,name")
  end
end
