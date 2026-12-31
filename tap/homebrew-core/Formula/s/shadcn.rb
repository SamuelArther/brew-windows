class Shadcn < Formula
  desc "CLI for adding components to your project"
  homepage "https://ui.shadcn.com"
  url "https://registry.npmjs.org/shadcn/-/shadcn-4.24.1.tgz"
  sha256 "bde8515cf0a1c5f3127075f9d54ec880d66390764aa99ef6f6c8ece9ceaf80fd"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e636b29f77baf8c599040a512d5648714b3d76f63463e2bde2f01a89e51883ae"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")

    # Build an `:all` bottle
    inreplace libexec/"lib/node_modules/shadcn/node_modules/systeminformation/lib/osinfo.js",
              "/opt/homebrew", HOMEBREW_PREFIX
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shadcn --version")

    pipe_output = pipe_output("#{bin}/shadcn init -d 2>&1", "brew\n")
    assert_match "Project initialization completed.", pipe_output
    assert_path_exists "#{testpath}/brew/components.json"
  end
end
