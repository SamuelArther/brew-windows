class RobloxTs < Formula
  desc "TypeScript-to-Luau Compiler for Roblox"
  homepage "https://roblox-ts.com/"
  url "https://registry.npmjs.org/roblox-ts/-/roblox-ts-3.0.0.tgz"
  sha256 "94e7ee8db40d0fab605601312838ca8d6d72242e78a8f01e02467f53c4232757"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "328e94e6a7b8411cd27f62daee209ec185eaa191412d0a0d49b77a2e4b082bf1"
  end

  depends_on "node"

  deny_network_access!

  def fetch
    system "npm", "install", *std_npm_args(prefix: Dir.mktmpdir)
  end

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")

    # Remove optional fsevents to make an all bottle.
    # This was default when scripts were run due to `node-gyp rebuild` failing
    rm_r libexec/"lib/node_modules/roblox-ts/node_modules/fsevents" if OS.mac?
  end

  test do
    output = shell_output("#{bin}/rbxtsc 2>&1", 1)
    assert_match "Unable to find tsconfig.json", output

    assert_match version.to_s, shell_output("#{bin}/rbxtsc --version")
  end
end
