class Asak < Formula
  desc "Cross-platform audio recording/playback CLI tool with TUI"
  homepage "https://github.com/chaosprint/asak"
  url "https://github.com/chaosprint/asak/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "ef9b0603c9901e497c78763cdb4ccb13a8c730d8a8496b4bbf3371569912e23e"
  license "MIT"
  head "https://github.com/chaosprint/asak.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "87466b022086965803fe118550258144f769e8dc502cb263bc4a2075ae9cff79"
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
    touch "play.wav"
    output = shell_output("#{bin}/asak play.wav 2>&1", 1)
    assert_match "no suitable format reader found", output

    assert_match version.to_s, shell_output("#{bin}/asak --version")
  end
end
