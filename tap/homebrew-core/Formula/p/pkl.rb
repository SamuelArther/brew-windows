class Pkl < Formula
  desc "CLI for the Pkl programming language"
  homepage "https://pkl-lang.org"
  url "https://github.com/apple/pkl/archive/refs/tags/0.33.2.tar.gz"
  sha256 "5652c2ce609a1fb2ce3370ebd3efe95fd633685def24bcc1174dba9d550d31ef"
  license "Apache-2.0"
  compatibility_version 1

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "922521438fc7b32189532469990727ae20eaddd16c313af7b3353b94226bb154"
  end

  depends_on "gradle" => :build
  depends_on "openjdk@21" => :build

  on_linux do
    depends_on "zlib-ng-compat"
  end

  allow_network_access! :build

  def install
    ENV["JAVA_HOME"] = dep("openjdk").opt_prefix

    arch = Hardware::CPU.arm? ? "aarch64" : "amd64"
    target_os = OS.mac? ? "mac" : "linux"
    job_name = "pkl-cli:#{target_os}Executable#{arch.capitalize}"

    args = %W[
      --no-daemon
      -DreleaseBuild=true
      -Dpkl.native-Dpolyglot.engine.userResourceCache=#{HOMEBREW_CACHE}/polyglot-cache
    ]

    system "gradle", *args, job_name
    archive_os = OS.mac? ? "macos" : "linux"
    bin.install "pkl-cli/build/executable/pkl-#{archive_os}-#{arch}" => "pkl"
    generate_completions_from_executable(bin/"pkl", "shell-completion")
  end

  test do
    assert_equal "1", pipe_output("#{bin}/pkl eval -x bar -", "bar = 1")

    assert_match version.to_s, shell_output("#{bin}/pkl --version")
  end
end
