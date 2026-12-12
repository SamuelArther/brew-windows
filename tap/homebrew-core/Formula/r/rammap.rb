class Rammap < Formula
  desc "Extensible and performant aligner and read mapper"
  homepage "https://github.com/jwanglab/rammap"
  license "MIT"
  head "https://github.com/jwanglab/rammap.git", branch: "main"

  stable do
    url "https://github.com/jwanglab/rammap/archive/refs/tags/v1.3.0.tar.gz"
    sha256 "9eae7f0eb07cbdb668cf2520e28dc49426070eceb5c3bf2e75e4efc89b078559"

    patch do
      url "https://github.com/jwanglab/rammap/commit/f6fecb920b429f77e7bab5c5d8a91116160f9247.patch?full_index=1"
      sha256 "139ef59944fcbca6901c176545f29dd816d077c24f6ac4f50254074ecfbc3e1f"
      type :backport
      resolves "https://github.com/jwanglab/rammap/pull/21"
    end
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "b58e3bf7946e40abc62d3051546931c4d8d9dc79a46c8d97ca4f5d1369d090ed"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "rammap")
  end

  test do
    # Deterministic pseudo-random reference; a repetitive one would not seed.
    seed = 12_345
    reference = Array.new(1200) do
      seed = ((seed * 1_103_515_245) + 12_345) % (2**31)
      "ACGT"[(seed >> 16) % 4]
    end.join
    wrapped_reference = reference.scan(/.{1,60}/).join("\n")
    (testpath/"ref.fa").write ">chr1\n#{wrapped_reference}\n"

    # A read lifted verbatim out of the reference, so it must align exactly.
    read = reference[300, 200]
    quality = "I" * read.length
    (testpath/"reads.fq").write "@read1\n#{read}\n+\n#{quality}\n"

    paf = shell_output("#{bin}/rammap -x map-ont ref.fa reads.fq 2>/dev/null")
    fields = paf.lines.first.chomp.split("\t")
    assert_equal "read1", fields[0]
    assert_equal "+", fields[4]
    assert_equal "chr1", fields[5]
    assert_equal "1200", fields[6]
    assert_equal "60", fields[11]
    assert_operator fields[9].to_i, :>=, 190

    sam = shell_output("#{bin}/rammap -x map-ont -a ref.fa reads.fq 2>/dev/null")
    assert_match "@SQ\tSN:chr1\tLN:1200", sam
    assert_match "200M", sam
    assert_match "NM:i:0", sam
  end
end
