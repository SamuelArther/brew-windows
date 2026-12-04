class Stylelint < Formula
  desc "Modern CSS linter"
  homepage "https://stylelint.io/"
  url "https://registry.npmjs.org/stylelint/-/stylelint-18.2.0.tgz"
  sha256 "3db58fafe9dda8152e06097c3cc25059fe0bea49fdbefd31d09ac8bb6d144b77"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "be5c26b6a217d6db245555ae0bef60d1ff679cba551598a676bcbb742f282844"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/".stylelintrc").write <<~JSON
      {
        "rules": {
          "block-no-empty": true
        }
      }
    JSON

    (testpath/"test.css").write <<~CSS
      a {
      }
    CSS

    output = shell_output("#{bin}/stylelint test.css 2>&1", 2)
    assert_match "Empty block", output

    assert_match version.to_s, shell_output("#{bin}/stylelint --version")
  end
end
