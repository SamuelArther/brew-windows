class Babel < Formula
  desc "Compiler for writing next generation JavaScript"
  homepage "https://babeljs.io/"
  url "https://registry.npmjs.org/@babel/cli/-/cli-8.1.7.tgz"
  sha256 "9354950475086a1dd2e41eb328a27b54d7787335453e251aa1e8e733d3af4e5e"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "23b459913b3b0451d6e4483d349757fb70196767bd5ceaa83fd322ca75c71a1c"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"script.js").write <<~JS
      [1,2,3].map(n => n + 1);
    JS

    system bin/"babel", "script.js", "--out-file", "script-compiled.js"
    assert_path_exists testpath/"script-compiled.js", "script-compiled.js was not generated"
  end
end
