class Revdiff < Formula
  desc "TUI for reviewing diffs, files, and documents with inline annotations"
  homepage "https://revdiff.com"
  url "https://github.com/umputun/revdiff/archive/refs/tags/v1.16.0.tar.gz"
  sha256 "129cdc6630785e499d917e2e91c80b87a0b72c538f65cd539ce29ad90069f210"
  license "MIT"
  head "https://github.com/umputun/revdiff.git", branch: "master"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "fedd086c38bf6b88209da49e6f9a12a19fc251d36fc920a6a7e134bdda5ffacf"
  end

  depends_on "go" => :build

  deny_network_access!

  def install
    ldflags = "-X main.revision=v#{version}" if build.stable?
    system "go", "build", "-mod=vendor", *std_go_args(ldflags:), "./app/revdiff"

    bash_completion.install "completions/revdiff.bash" => "revdiff"
    zsh_completion.install "completions/revdiff.zsh" => "_revdiff"
    fish_completion.install "completions/revdiff.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/revdiff --version") if build.stable?

    (testpath/"old.txt").write "a\nb\n"
    (testpath/"new.txt").write "a\nc\n"

    require "pty"
    args = %w[
      --compare-old=old.txt
      --compare-new=new.txt
      --start-at-change
      --output=review.md
    ]
    PTY.spawn(bin/"revdiff", *args) do |r, w, pid|
      sleep 1
      w.write "a" # annotate the first changed line
      sleep 1
      w.write "rename b to c\r"
      sleep 1
      w.write "q"
      r.read
    rescue Errno::EIO
      # GNU/Linux raises EIO when read is done on closed pty
    ensure
      Process.wait(pid)
    end
    assert_equal "## new.txt:2 (-)\nrename b to c\n", (testpath/"review.md").read
  end
end
