class Ko < Formula
  desc "Build and deploy Go applications on Kubernetes"
  homepage "https://ko.build"
  url "https://github.com/ko-build/ko/archive/refs/tags/v0.19.2.tar.gz"
  sha256 "fd032016f8f121f39908302e9bb5bb5e2458c894ea8eb0aa9fc1a440c3ca4eb0"
  license "Apache-2.0"
  head "https://github.com/ko-build/ko.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "e6d0874a61620e0fd73457b6827932e23e5e988a943138b372ab4af1f1db7e65"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: "-X github.com/google/ko/pkg/commands.Version=#{version}")

    generate_completions_from_executable(bin/"ko", shell_parameter_format: :cobra)
  end

  test do
    output = shell_output("#{bin}/ko login reg.example.com -u brew -p test 2>&1")
    # Windows prints the path with backslashes.
    config = testpath/".docker/config.json"
    assert_match "logged in via #{OS.windows? ? config.to_s.tr("/", "\\") : config}", output
  end
end
