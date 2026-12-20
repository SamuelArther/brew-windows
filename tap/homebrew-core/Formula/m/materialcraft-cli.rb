class MaterialcraftCli < Formula
  desc "Headless MaterialCraft CLI and MCP server to cook, export and render materials"
  homepage "https://getartcraft.com/apps/materialcraft"
  url "https://github.com/storytold/materialcraft/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "77ffbac54d1ecaea915d63ad6977f76d1cf4032e6046561d69ce981298266745"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/storytold/materialcraft.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "10558802c18e7225237cba4d239082272f5867d5c92fdfae9ee8a4bcd9328ec7"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "apps/materialcraft-cli")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/materialcraft-cli --version")

    system bin/"materialcraft-cli", "new", "pbr", "test.sbs", "--size", "256", "--name", "Brew"
    graph = JSON.parse(shell_output("#{bin}/materialcraft-cli info test.sbs"))["graphs"].first
    assert_equal ["material", "Brew"], graph.values_at("kind", "name")

    files = JSON.parse(shell_output("#{bin}/materialcraft-cli export test.sbs out --format png"))["files"]
    assert_includes files, "out/Brew_basecolor.png"
    png = (testpath/"out/Brew_basecolor.png").binread
    assert_equal "\x89PNG".b, png[0, 4]
    assert_equal [256, 256], png[16, 8].unpack("NN")
  end
end
