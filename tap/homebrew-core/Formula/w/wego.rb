class Wego < Formula
  desc "Weather app for the terminal"
  homepage "https://github.com/schachmat/wego"
  url "https://github.com/schachmat/wego/archive/refs/tags/3.1.1.tar.gz"
  sha256 "5d536ac9a79e003e3fce58764c8a9c8d34262c7e03ad7268a8f7a6e9bd87028e"
  license "ISC"
  head "https://github.com/schachmat/wego.git", branch: "master"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "375ff7752bdf7ccbdc9a5f068da29dd8e53fc2ccd7ee111c0cec5c6cc350c319"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args
  end

  test do
    ENV["WEGORC"] = testpath/".wegorc"
    (testpath/"weather.json").write <<~JSON
      {"Location": "Homebrew", "Current": {"Desc": "Light drizzle", "TempC": 21}}
    JSON

    output = shell_output("#{bin}/wego -backend json -location weather.json -days 0")
    assert_match "Weather for Homebrew", output
    assert_match "Light drizzle", output
  end
end
