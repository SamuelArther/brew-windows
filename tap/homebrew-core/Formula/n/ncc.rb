class Ncc < Formula
  desc "Compile a Node.js project into a single file"
  homepage "https://github.com/vercel/ncc"
  url "https://registry.npmjs.org/@vercel/ncc/-/ncc-0.45.1.tgz"
  sha256 "1b201fc5f5536d28a532cb64ad55ed8ac666c100727f7f71a9389e8ba86b0363"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "1f20fa58acb21f2bfa89bd397e99dbec8c1552888e139168c983796491649291"
  end

  depends_on "node"

  deny_network_access!

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"input.js").write <<~JS
      function component() {
        const element = document.createElement('div');
        element.innerHTML = 'Hello' + ' ' + 'webpack';
        return element;
      }

      document.body.appendChild(component());
    JS

    system bin/"ncc", "build", "input.js", "-o", "dist"
    assert_match "document.createElement", File.read("dist/index.js")
  end
end
