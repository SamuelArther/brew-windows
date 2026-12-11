class DockerClean < Formula
  desc "Clean Docker containers, images, networks, and volumes"
  homepage "https://github.com/ZZROTDesign/docker-clean"
  url "https://github.com/ZZROTDesign/docker-clean/archive/refs/tags/v2.0.4.tar.gz"
  sha256 "4b636fd7391358b60c05b65ba7e89d27eaf8dd56cc516f3c786b59cadac52740"
  license "MIT"

  deny_network_access!

  bottle do
    sha256 cellar: :any, x86_64_windows: "c71de7ba0d8978798cb4e308819126fa65ba3a8b77aa4c15260eccfa01faf3e7"
  end

  def install
    bin.install "docker-clean"
  end

  test do
    system bin/"docker-clean", "--help"
  end
end
