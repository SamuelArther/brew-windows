class Asak < Formula
  desc "Cross-platform audio recording/playback CLI tool with TUI"
  homepage "https://github.com/chaosprint/asak"
  url "https://github.com/chaosprint/asak/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "6ae0b4fa884186c8de58d78e65d37c3d946611211ea768342b912c382baf6f24"
  license "MIT"
  head "https://github.com/chaosprint/asak.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "6a31cc2d5a79bfba1daaf73d1ece32d6e8c98143eeda677fdaf7e73fa5d79985"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  on_linux do
    depends_on "alsa-lib"
    depends_on "jack" => :no_linkage
  end

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args

    bash_completion.install "target/completions/asak.bash" => "asak"
    fish_completion.install "target/completions/asak.fish"
    zsh_completion.install "target/completions/_asak"
    man1.install "target/man/asak.1"
  end

  test do
    output = shell_output("#{bin}/asak play 2>&1", 2)
    assert_match "unexpected argument 'play' found", output

    assert_match version.to_s, shell_output("#{bin}/asak --version")
  end
end
