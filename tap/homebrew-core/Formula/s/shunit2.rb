class Shunit2 < Formula
  desc "Unit testing framework for Bourne-based shell scripts"
  homepage "https://github.com/kward/shunit2"
  url "https://github.com/kward/shunit2/archive/refs/tags/v2.1.8.tar.gz"
  sha256 "b2fed28ba7282e4878640395284e43f08a029a6c27632df73267c8043c71b60c"
  license "Apache-2.0"

  deny_network_access!

  bottle do
    sha256 cellar: :any, x86_64_windows: "bcceb7cefa8e74d21304ad722bcce0ac73de2b0e5d0c041f072a3b46e938db3f"
  end

  def install
    bin.install "shunit2"
  end

  test do
    system bin/"shunit2"
  end
end
