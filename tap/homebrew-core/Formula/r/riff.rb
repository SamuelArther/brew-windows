class Riff < Formula
  desc "Diff filter highlighting which line parts have changed"
  homepage "https://github.com/walles/riff"
  url "https://github.com/walles/riff/archive/refs/tags/3.7.1.tar.gz"
  sha256 "9e3ed3eb02d39d677ed5e5871ce3dc3ba865f2f961dba532d8cfbe9862c9bf60"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "00ea82fd5ffabe0c5665a504943073cc94bafb4f1fe08c09c0ed26b24bc878bd"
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
    # Windows has no /etc/passwd; any file compared with itself shows no differences.
    same = OS.windows? ? (testpath/"same.txt").tap { |f| f.write "same\n" } : "/etc/passwd"
    assert_empty shell_output("#{bin}/riff #{same} #{same}")
    assert_match version.to_s, shell_output("#{bin}/riff --version")
  end
end
