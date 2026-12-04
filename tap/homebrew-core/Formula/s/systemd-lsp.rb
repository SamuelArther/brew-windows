class SystemdLsp < Formula
  desc "Language server for systemd unit files"
  homepage "https://github.com/JFryy/systemd-lsp"
  url "https://github.com/JFryy/systemd-lsp/archive/refs/tags/v2026.12.03.tar.gz"
  sha256 "cc2177a721e1a08818ed4adb416c48b850ef0b3ad6c7f6ac2405013a9ece3803"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "5b559021e37bdd19e10feac36cb446f9030077c8a8701542c3789e9eaa363249"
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
    (testpath/"test.service").write <<~EOS
      [Service]
      ExecTest=brew
    EOS
    assert_match "Unknown directive 'ExecTest' in [Service] section",
      shell_output("#{bin}/systemd-lsp test.service")
  end
end
