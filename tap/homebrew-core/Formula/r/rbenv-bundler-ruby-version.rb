class RbenvBundlerRubyVersion < Formula
  desc "Pick a ruby version from bundler's Gemfile"
  homepage "https://github.com/aripollak/rbenv-bundler-ruby-version"
  url "https://github.com/aripollak/rbenv-bundler-ruby-version/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "96c6b7eb191d436142fef0bb8c28071d54aca3e1a10ca01a525d1066699b03f2"
  license "Unlicense"
  revision 1
  head "https://github.com/aripollak/rbenv-bundler-ruby-version.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "80e66c621ffa28b2a440df285f108faa488f7a54193299f5cf26dd8a23449d2f"
  end

  depends_on "rbenv"

  deny_network_access!

  def install
    prefix.install Dir["*"]
  end

  test do
    (testpath/"Gemfile").write("ruby \"2.1.5\"")
    system "rbenv", "bundler-ruby-version"
  end
end
