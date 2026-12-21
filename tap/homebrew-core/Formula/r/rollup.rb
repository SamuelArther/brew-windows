class Rollup < Formula
  desc "Next-generation ES module bundler"
  homepage "https://rollupjs.org/"
  url "https://registry.npmjs.org/rollup/-/rollup-5.1.0.tgz"
  sha256 "e534cc980b687f8e306b7a48cfa7337b3747116a9fe0877115acf98f8439a057"
  license all_of: ["ISC", "MIT"]

  bottle do
    sha256 cellar: :any, x86_64_windows: "0f351a38ac9c28d6c83e44ce0776fba905ff28754d982ad4fd05c72b5e7dae7e"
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
