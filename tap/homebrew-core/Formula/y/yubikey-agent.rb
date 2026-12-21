class YubikeyAgent < Formula
  desc "Seamless ssh-agent for YubiKeys and other PIV tokens"
  homepage "https://github.com/FiloSottile/yubikey-agent"
  url "https://github.com/FiloSottile/yubikey-agent/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "98d9252174340e7fccef6668e88d66eefbeac19fe06877a977cd4dae01b13925"
  license "BSD-3-Clause"
  head "https://github.com/FiloSottile/yubikey-agent.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "20995d6aed4b4c2c25183006feeaa1584c4ff0b0038328fb69ef6a492de23df8"
  end

  depends_on "go" => :build
  depends_on "pkgconf" => :build

  uses_from_macos "pcsc-lite"

  on_linux do
    depends_on "pinentry"
  end

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ENV["CGO_ENABLED"] = "1" if OS.linux? && Hardware::CPU.arm?
    system "go", "build", *std_go_args(ldflags: "-X main.Version=v#{version}")
    (var/"run").mkpath
  end

  def caveats
    <<~EOS
      To use this SSH agent, set this variable in your ~/.zshrc and/or ~/.bashrc:
        export SSH_AUTH_SOCK="#{var}/run/yubikey-agent.sock"
    EOS
  end

  service do
    run [opt_bin/"yubikey-agent", "-l", var/"run/yubikey-agent.sock"]
    keep_alive true
    log_path var/"log/yubikey-agent.log"
    error_log_path var/"log/yubikey-agent.log"
  end

  test do
    socket = testpath/"yubikey-agent.sock"
    spawn bin/"yubikey-agent", "-l", socket
    sleep 1
    assert_path_exists socket
  end
end
