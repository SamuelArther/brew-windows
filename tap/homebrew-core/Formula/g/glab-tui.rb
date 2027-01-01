class GlabTui < Formula
  desc "Terminal user interface for GitLab and GitHub"
  homepage "https://github.com/rcieri/glab-tui"
  url "https://github.com/rcieri/glab-tui/archive/refs/tags/v0.10.1.tar.gz"
  sha256 "05cbee1c813add5b59425e2d3c927bfc29153f961b43b1739cc7550d11e3f593"
  license "MIT"
  head "https://github.com/rcieri/glab-tui.git", branch: "main"

  bottle do
    sha256 cellar: :any, x86_64_windows: "429c4e44dbddd64491d1ae70792840a37378625c890a70622a761afa73c018fa"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "Recent repositories:", shell_output("#{bin}/glab-tui repos")
  end
end
