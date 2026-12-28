class Mitos < Formula
  desc "Fast and minimal text editor"
  homepage "https://mitos.computer"
  url "https://github.com/mitos-editor/mitos/releases/download/v0.4.0/mitos-v0.4.0-source.tar.xz"
  sha256 "8a9526d5241fb2d377027a3def7968bfbdfc1b301f24f3e418335067ac9bfdfd"
  license "MPL-2.0"
  head "https://github.com/mitos-editor/mitos.git", branch: "main"

  # Upstream tags nightly builds; the regex matches only stable version tags.
  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "a3100866941c5d1a7256c1aa070df3145bcb47d1df4beefa7ab7897d7e63797a"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args

    # Release archives already contain the pinned grammar sources.
    system "cargo", "run", "--locked", "--package", "grammar-build", "--bin", "grammar-fetch" if build.head?
  end

  def install
    # Write compiled grammars into the build tree's runtime directory.
    ENV["CARGO_MANIFEST_DIR"] = buildpath/"crates/term"

    system "cargo", "install", "-vv", *std_cargo_args(path: "crates/term")
    system bin/"ms", "--grammar", "build", "--strict"

    rm_r "runtime/grammars/sources/"
    libexec.install "runtime"
    bin.env_script_all_files libexec/"bin", MITOS_RUNTIME: "${MITOS_RUNTIME:-#{libexec}/runtime}"

    bash_completion.install "contrib/completion/ms.bash" => "ms"
    fish_completion.install "contrib/completion/ms.fish"
    zsh_completion.install "contrib/completion/ms.zsh" => "_ms"
  end

  test do
    assert_match "Mitos terminal application", shell_output("#{bin}/ms --help")

    health = shell_output("#{bin}/ms --health rust")
    assert_match(/parser.*loaded/, health)
    assert_match(/Highlight.*queries.*found/, health)
  end
end
