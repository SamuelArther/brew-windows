class Rollup < Formula
  desc "Next-generation ES module bundler"
  homepage "https://rollupjs.org/"
  url "https://registry.npmjs.org/rollup/-/rollup-5.0.4.tgz"
  sha256 "e18f77ff41cf1b999b5977f33964b707a14c3715ee9d599c4fad5d88cb47d1bf"
  license all_of: ["ISC", "MIT"]

  bottle do
    sha256 cellar: :any, x86_64_windows: "ab6c402f801dff0853f701ff77456e0ada78c3b9be310d0691dde85928ec6526"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"test/main.js").write <<~JS
      import foo from './foo.js';
      export default function () {
        console.log(foo);
      }
    JS

    (testpath/"test/foo.js").write <<~JS
      export default 'hello world!';
    JS

    expected = <<~JS
      'use strict';

      var foo = 'hello world!';

      function main () {
        console.log(foo);
      }

      module.exports = main;
    JS

    assert_equal expected, shell_output("#{bin}/rollup #{testpath}/test/main.js -f cjs")
  end
end
