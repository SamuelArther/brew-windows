class Cx < Formula
  desc "CLI for querying and managing Coralogix observability data"
  homepage "https://github.com/coralogix/cx-cli"
  url "https://github.com/coralogix/cx-cli/archive/refs/tags/v0.1.41.tar.gz"
  sha256 "aa6def5694fe54df45b6cd8e921e18529ac906910c6477c2960468dc8f3595cf"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "d6e2b466632e4f4f40a5071f0ea6bd9199b7d5ec43ec7ed6eae4018f9f9162c4"
  end

  depends_on "rust" => :build

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "dbus"
  end

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    ENV["CX_NO_UPDATE_NOTIFIER"] = "1"
    assert_match version.to_s, shell_output("#{bin}/cx --version")

    schema = JSON.parse(shell_output("#{bin}/cx schema"))
    assert_equal "cx", schema["name"]
  end
end
