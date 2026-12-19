class TexturecraftCli < Formula
  desc "Headless TextureCraft CLI and MCP server to build, bake and export textures"
  homepage "https://getartcraft.com/apps/texturecraft"
  url "https://github.com/storytold/texturecraft/archive/refs/tags/v0.7.4.tar.gz"
  sha256 "69031c962bbae181a23007a9bb4e37d59a944dd3f224434f6f4f90729082d054"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/storytold/texturecraft.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "66b93a887512a34610997799193a0a02a31e46e39feb1690f64c80f6bb2db9f6"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "apps/texturecraft-cli")

    # Shell completions and man pages, generated from the CLI's clap definition by the
    # project's own example.
    system "cargo", "run", "--locked", "--release", "--package", "texturecraft-cli",
           "--example", "man-and-completions", "--", buildpath/"cli-docs"
    bash_completion.install "cli-docs/texturecraft-cli.bash" => "texturecraft-cli"
    zsh_completion.install "cli-docs/_texturecraft-cli"
    fish_completion.install "cli-docs/texturecraft-cli.fish"
    man1.install Dir["cli-docs/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/texturecraft-cli --version")

    system bin/"texturecraft-cli", "new", "builtin:cube", "test.tcraft", "--resolution", "256", "--no-prefs"
    info = JSON.parse(shell_output("#{bin}/texturecraft-cli info test.tcraft --no-prefs"))
    assert_equal ["Cube"], info["mesh"]["materials"]
    assert_equal 256, info["textureSets"].first["blockResolution"]

    system bin/"texturecraft-cli", "export", "test.tcraft", "out", "--format", "png", "--no-prefs"
    png = (testpath/"out/cube_Cube_baseColor.png").binread
    assert_equal "\x89PNG".b, png[0, 4]
    assert_equal [256, 256], png[16, 8].unpack("NN")
  end
end
