class Lego < Formula
  desc "Let's Encrypt client and ACME library"
  homepage "https://go-acme.github.io/lego/"
  url "https://github.com/go-acme/lego/archive/refs/tags/v5.10.3.tar.gz"
  sha256 "03843879c15b7cf37085da7848889d6d27131a62d71f8fdaa0d026da1236833a"
  license "MIT"
  head "https://github.com/go-acme/lego.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "8176f894c067db9997bbba2e5ea3305f0b4d1b73a77e572fb8e1b1bd7f7ee53a"
  end

  depends_on "go" => :build

  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  test do
    output = shell_output("#{bin}/lego run -a --email test@brew.sh --dns digitalocean -d brew.test 2>&1", 1)
    assert_match "some credentials information are missing: DO_AUTH_TOKEN", output

    (testpath/".lego.yml").write <<~YAML
      challenges:
        dns:
          dns:
            provider: digitalocean
      certificates:
        brew:
          challenge: dns
          domains:
            - brew.test
    YAML
    assert_match "The configuration file is valid", shell_output("#{bin}/lego validate 2>&1")

    assert_match version.to_s, shell_output("#{bin}/lego -v")
  end
end
