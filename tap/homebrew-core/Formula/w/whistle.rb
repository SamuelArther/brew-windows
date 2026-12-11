class Whistle < Formula
  desc "HTTP, HTTP2, HTTPS, Websocket debugging proxy"
  homepage "https://wproxy.org/"
  url "https://registry.npmjs.org/whistle/-/whistle-2.10.16.tgz"
  sha256 "7a86325ee74accbd0b7ba96453d9603cef8a3b12283b18ad031ac8f86d0a4402"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "becc528cb0697160422edbeac042089f9e3bb952d713a5c6aa652c99f42166fd"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"package.json").write('{"name": "test"}')
    system bin/"whistle", "start"
    system bin/"whistle", "stop"
  end
end
