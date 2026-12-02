class Pyrefly < Formula
  desc "Fast type checker and IDE for Python"
  homepage "https://pyrefly.org/"
  url "https://github.com/pyrefly-org/pyrefly/archive/refs/tags/1.5.1.tar.gz"
  sha256 "26e9d1c340d792437c41798d56a61b1e4426b3f3deed0393492fb06fb21bdeda"
  license "MIT"
  head "https://github.com/pyrefly-org/pyrefly.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "48786d0c38e07984f2744738c46b739c0a8607165b6ba1ec859d79000ebc4898"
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
