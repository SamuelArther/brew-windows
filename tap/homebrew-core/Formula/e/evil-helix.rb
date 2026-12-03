class EvilHelix < Formula
  desc "Soft fork of the helix editor"
  homepage "https://evil-helix.github.io"
  license "MPL-2.0"
  head "https://github.com/usagi-flow/evil-helix.git", branch: "main"

  stable do
    url "https://github.com/usagi-flow/evil-helix/archive/refs/tags/release-20250915.tar.gz"
    sha256 "1a5dc826890eede336b2f2cabbb1bb19b3e25ebbc0c42ac09eb7d9348bbf27cc"

    # Backport the gotmpl grammar switch, its previous repository was deleted
    patch do
      url "https://github.com/usagi-flow/evil-helix/commit/7ea891969ae2592403ce1ee2c84fa119133c5cea.patch?full_index=1"
      sha256 "d9c4eb16ca38063c9bd4d40ec77dc3ee334d16ba6af14f38273c3a319594219e"
      type :backport
      resolves "https://github.com/helix-editor/helix/pull/14746"
    end
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "3487c4a862c2f48c391b37cc124359334693f9c5494e91aebe7297506642248b"
  end

  depends_on "rust" => :build

  conflicts_with "helix", because: "both install `hx` binaries"
  conflicts_with "hex", because: "both install `hx` binaries"

  # Build needs to git clone all grammars defined in:
  # https://github.com/usagi-flow/evil-helix/blob/main/languages.toml
  allow_network_access! :build

  def install
    ENV["HELIX_DEFAULT_RUNTIME"] = libexec/"runtime"
    system "cargo", "install", "-vv", *std_cargo_args(path: "helix-term")
    rm_r "runtime/grammars/sources/"
    libexec.install "runtime"

    bash_completion.install "contrib/completion/hx.bash" => "hx"
    fish_completion.install "contrib/completion/hx.fish"
    zsh_completion.install "contrib/completion/hx.zsh" => "_hx"
  end

  test do
    assert_match "✓", shell_output("#{bin}/hx --health")
  end
end
