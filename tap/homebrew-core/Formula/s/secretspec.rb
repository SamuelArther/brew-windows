class Secretspec < Formula
  desc "Declarative secrets management tool"
  homepage "https://secretspec.dev"
  url "https://github.com/cachix/secretspec/archive/refs/tags/v0.22.0.tar.gz"
  sha256 "e7f0cbf293a9ce97b7cb598a168d4f16d24adc8603a0d84a7c6404e52b0ed982"
  license "Apache-2.0"
  head "https://github.com/cachix/secretspec.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "95e2a5fa2716a0f4b0eb4cfdce959cf9a13849d0799bd3162e5b3cf4f197f168"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  on_linux do
    depends_on "dbus"
  end

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "secretspec")
    generate_completions_from_executable(bin/"secretspec", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secretspec --version")
    system bin/"secretspec", "init"
    assert_path_exists testpath/"secretspec.toml"
  end
end
