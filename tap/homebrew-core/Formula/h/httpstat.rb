class Httpstat < Formula
  include Language::Python::Shebang

  desc "Curl statistics made simple"
  homepage "https://github.com/reorx/httpstat"
  url "https://github.com/reorx/httpstat/archive/refs/tags/1.3.2.tar.gz"
  sha256 "56c45aebdb28160dd16c73cf23af8208c19b30ec0166790685dfec115df9c92f"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "154a0ec2aacaf6e223010cabd9e72a715a3deca4003cb15c79ba22dfcd0b0c03"
  end

  uses_from_macos "curl"
  uses_from_macos "python"

  allow_network_access! :test

  def install
    rw_info = python_shebang_rewrite_info("/usr/bin/env python3")
    rewrite_shebang rw_info, "httpstat.py"
    bin.install "httpstat.py" => "httpstat"
  end

  test do
    assert_match "HTTP", shell_output("#{bin}/httpstat https://github.com")
  end
end
