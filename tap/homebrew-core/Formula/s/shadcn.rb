class Shadcn < Formula
  desc "CLI for adding components to your project"
  homepage "https://ui.shadcn.com"
  url "https://registry.npmjs.org/shadcn/-/shadcn-4.24.0.tgz"
  sha256 "aeeb47d4ed8e71b1ea155852a97d8073ab3465b8d3cd6b331331e87e9fb13f73"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "a170c562b3146a7fc8aea30afd3c42e4edce75390bfed71f5df81d155a4428cb"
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
