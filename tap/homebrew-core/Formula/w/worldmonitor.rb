class Worldmonitor < Formula
  desc "Command-line client for the World Monitor global intelligence API"
  homepage "https://worldmonitor.app/docs/cli"
  url "https://registry.npmjs.org/worldmonitor/-/worldmonitor-0.2.3.tgz"
  sha256 "f4544252d965db8b1702f83edd73a33ee2d5dc75a11b02e58e688bf88a17b056"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "d0f89a58f01f6ebe4ee09dfe5780c51a71de588a029d3a696b4c80d1999beb19"
  end

  depends_on "node"

  allow_network_access! :test

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/worldmonitor --version")
    assert_match version.to_s, shell_output("#{bin}/wm --version")

    output = shell_output("#{bin}/worldmonitor call get_sources --view summary --timeout 15000")
    result = JSON.parse(output).fetch("structuredContent")
    assert_equal "summary", result.fetch("view")
    assert_operator result.fetch("summary").fetch("providerCount"), :>, 0
  end
end
