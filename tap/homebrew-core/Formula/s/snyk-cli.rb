class SnykCli < Formula
  desc "Scans and monitors projects for security vulnerabilities"
  homepage "https://snyk.io"
  url "https://registry.npmjs.org/snyk/-/snyk-1.1309.1.tgz"
  sha256 "a58bd6a71bd4c3b759752933d3bee1c4c8b2c12f0206d8668a1ebb1dfb4e8c56"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "cb2faa506ea03a27a09b2cdfee4f517ed091b966c729f193ddd01e586fd6d4fd"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    # Highly dependents on npm scripts to install wrapper bin files
    system "npm", "install", *std_npm_args(ignore_scripts: false)
    bin.install_symlink libexec.glob("bin/*")

    # Remove x86-64 ELF binaries on incompatible platforms
    # TODO: Check if these should be built from source
    rm(libexec.glob("lib/node_modules/snyk/dist/cli/*.node")) if !OS.linux? || !Hardware::CPU.intel?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snyk version")

    output = shell_output("#{bin}/snyk auth homebrew", 2)
    assert_match "authentication failed (timeout)", output
  end
end
