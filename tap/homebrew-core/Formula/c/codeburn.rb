class Codeburn < Formula
  desc "See where your AI coding tokens go - by task, tool, model, and project"
  homepage "https://codeburn.app/"
  url "https://registry.npmjs.org/codeburn/-/codeburn-0.9.29.tgz"
  sha256 "7ac5268110cd8df5e1053e5082554f1c56fa3a98c5b055db6c2e3631137b7a5d"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "c46b74c53e7a8e6f62a1494e63d7b8dc32f46ea591d591d9bc6f4574ec8ac40e"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    output = shell_output("#{bin}/codeburn report --period today --format json")
    assert_match "\"generated\"", output
    assert_match "\"period\":", output
    assert_match "\"overview\"", output
  end
end
