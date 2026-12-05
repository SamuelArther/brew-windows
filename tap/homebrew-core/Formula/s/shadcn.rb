class Shadcn < Formula
  desc "CLI for adding components to your project"
  homepage "https://ui.shadcn.com"
  url "https://registry.npmjs.org/shadcn/-/shadcn-4.24.1.tgz"
  sha256 "bde8515cf0a1c5f3127075f9d54ec880d66390764aa99ef6f6c8ece9ceaf80fd"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "dc1dec8f70aac861744139b347f32ef2431600436bf510a81fbf5e694980190b"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shadcn --version")

    pipe_output = pipe_output("#{bin}/shadcn init -d 2>&1", "brew\n")
    assert_match "Project initialization completed.", pipe_output
    assert_path_exists "#{testpath}/brew/components.json"
  end
end
