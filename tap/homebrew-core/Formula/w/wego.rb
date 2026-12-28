class Wego < Formula
  desc "Weather app for the terminal"
  homepage "https://github.com/schachmat/wego"
  url "https://github.com/schachmat/wego/archive/refs/tags/3.1.tar.gz"
  sha256 "7924bcb03e330e02dbbd0275ff263e43582842e8d0bfd6a863235810e9fa19b6"
  license "ISC"
  head "https://github.com/schachmat/wego.git", branch: "master"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "f59c605d164237b5ce6e882c2993f89ef42ffd038e860d750285e05f256ecdc8"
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
