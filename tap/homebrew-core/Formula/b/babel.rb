class Babel < Formula
  desc "Compiler for writing next generation JavaScript"
  homepage "https://babeljs.io/"
  url "https://registry.npmjs.org/@babel/cli/-/cli-8.1.8.tgz"
  sha256 "8098dd721649c53c11bce5d678e1dba03afba28e4e7861e4a2ad69cc10bffcac"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "c795f16e01076bddd0e4477e5eb1db2f179264c26e540c4d1665df2ed540c2c5"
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
