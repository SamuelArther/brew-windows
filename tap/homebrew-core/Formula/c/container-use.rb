class ContainerUse < Formula
  desc "Dev envs for coding agents. Run multiple agents safely with your stack"
  homepage "https://container-use.com/introduction"
  url "https://github.com/dagger/container-use/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "951105f0b4a9bfd9f52e7bb3a2d245e800df4b8449704cd34001833ee888a02d"
  license "Apache-2.0"
  head "https://github.com/dagger/container-use.git", branch: "main"

  deprecate! date: "2026-12-27", because: :repo_archived
  disable! date: "2027-12-27", because: :repo_archived

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "325aa59aef74ad484ded8c6944792320116db6a87154d552dccedad3ff8f0d0d"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: :goreleaser), "./cmd/container-use"

    generate_completions_from_executable(bin/"container-use", shell_parameter_format: :cobra)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/container-use version 2>&1")

    system "git", "init"
    assert_match "No environment variables configured", shell_output("#{bin}/container-use config env list")
  end
end
