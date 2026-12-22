class Tldx < Formula
  desc "Generate domain names from keywords and check their availability"
  homepage "https://tldx.brandonyoung.dev"
  url "https://github.com/brandonyoungdev/tldx/archive/refs/tags/v1.7.0.tar.gz"
  sha256 "e9094b82beb0c9c7580f937886c8433fcf43f63287156b1fa9a445f9249b849d"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "95f925fa31e7f00731ad17fb810bfcbe9b82314a4ee22a27a16a8bd56149c383"
  end

  depends_on "go" => :build

  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: "-X github.com/brandonyoungdev/tldx/cmd.Version=#{version}")
    generate_completions_from_executable(bin/"tldx", shell_parameter_format: :cobra)
  end

  test do
    assert_match "brew.sh is not available", shell_output("#{bin}/tldx brew --tlds sh")

    assert_match version.to_s, shell_output("#{bin}/tldx --version")
  end
end
