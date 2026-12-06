class Mitos < Formula
  desc "Fast and minimal text editor"
  homepage "https://mitos.computer"
  url "https://github.com/mitos-editor/mitos/releases/download/v0.3.0/mitos-v0.3.0-source.tar.xz"
  sha256 "7f9d5fc64bc3a1ed7843353ea930dd6b1032485b4f75d6f10304963107e7d1be"
  license "MPL-2.0"
  head "https://github.com/mitos-editor/mitos.git", branch: "main"

  # Upstream tags nightly builds; the regex matches only stable version tags.
  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "0904f8e533e072241e658e795b2203a99bac9c3a55622440dc4ea035d4fca532"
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
