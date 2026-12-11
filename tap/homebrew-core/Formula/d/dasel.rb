class Dasel < Formula
  desc "JSON, YAML, TOML, XML, and CSV query and modification tool"
  homepage "https://daseldocs.tomwright.me"
  url "https://github.com/TomWright/dasel/archive/refs/tags/v3.12.0.tar.gz"
  sha256 "1564a6a5b7c8c83a25ba9b54a6f2785de9f082f8e3e56beb581dfbb1573fc63a"
  license "MIT"
  head "https://github.com/TomWright/dasel.git", branch: "master"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "0914d788a4d8e0e169ec7795fa484f3137c6a739370e16329715726501981f9c"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ldflags = "-X github.com/tomwright/dasel/v#{version.major}/internal.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/dasel"

    generate_completions_from_executable(bin/"dasel", "completion", shells: [:bash, :zsh, :fish, :pwsh])

    (man1/"dasel.1").write Utils.safe_popen_read(bin/"dasel", "man")
  end

  test do
    assert_equal "\"Tom\"", pipe_output("#{bin}/dasel -i json 'name'", '{"name": "Tom"}', 0).chomp
    assert_match version.to_s, shell_output("#{bin}/dasel version")
  end
end
