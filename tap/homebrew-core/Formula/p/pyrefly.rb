class Pyrefly < Formula
  desc "Fast type checker and IDE for Python"
  homepage "https://pyrefly.org/"
  url "https://github.com/pyrefly-org/pyrefly/archive/refs/tags/1.5.2.tar.gz"
  sha256 "dd8af0498eff90ae93b50dcb39dd8bf563fcb5b82a0104d84f12a98b19fd5f6b"
  license "MIT"
  head "https://github.com/pyrefly-org/pyrefly.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "dbf0ed8d56b2537ace526f6d9d63831b8c5502734deb5018163fa4468f84d65d"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "pyrefly")
  end

  test do
    system bin/"pyrefly", "init"
    (testpath/"test.py").write <<~PYTHON
      def hello(name: str) -> int:
          return f"Hello, {name}!"
    PYTHON

    output = shell_output("#{bin}/pyrefly check #{testpath}/test.py 2>&1", 1)
    assert_match "`str` is not assignable to declared return type `int`", output
  end
end
