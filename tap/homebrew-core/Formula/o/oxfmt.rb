class Oxfmt < Formula
  desc "High-performance formatting tool for JavaScript and TypeScript"
  homepage "https://oxc.rs/"
  url "https://github.com/oxc-project/oxc/archive/refs/tags/oxfmt_v0.83.0.tar.gz"
  sha256 "89a91384f165a575cd5c52b95833216062c43f04215cdb1c8a8a7ef7496d6d3e"
  license "MIT"

  livecheck do
    url :stable
    regex(/^oxfmt[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "163bfd3a9ed2ff07f569e06fe4aa73c5888bc17738069918c904a7c6b763f47c"
  end

  depends_on "cmake" => :build # for libmimalloc-sys2
  depends_on "pnpm" => :build
  depends_on "rust" => :build
  depends_on "node"

  deny_network_access!

  def fetch
    # napi needs to download all targets
    system "cargo", "fetch", "--locked", "--manifest-path", "apps/oxfmt/Cargo.toml"
    system "pnpm", "with", "current", "install", "--frozen-lockfile", "--ignore-scripts"
    cd "npm/oxfmt" do
      system "npm", "install", *std_npm_args(prefix: Dir.mktmpdir)
    end
  end

  def install
    ENV["CARGO_NET_OFFLINE"] = "true"
    ENV["pnpm_config_pm_on_fail"] = "ignore"

    system "pnpm", "--offline", "with", "current", "--dir", "apps/oxfmt", "run", "build"
    mv "apps/oxfmt/dist", "npm/oxfmt/dist"

    # Not using `pnpm deploy` as pnpm-lock.yaml was created with autoInstallPeers
    cd "npm/oxfmt" do
      system "npm", "install", "--offline", *std_npm_args
      buildpath.install_metafiles # replace monorepo metafiles
    end
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"test.js").write("const arr = [1,2];")
    system bin/"oxfmt", "test.js"
    assert_equal "const arr = [1, 2];\n", (testpath/"test.js").read
  end
end
