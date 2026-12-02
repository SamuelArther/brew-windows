class WpCliCompletion < Formula
  desc "Bash completion for Wpcli"
  homepage "https://github.com/wp-cli/wp-cli"
  url "https://github.com/wp-cli/wp-cli/archive/refs/tags/v3.0.1.tar.gz"
  sha256 "a8f85592dccdd509f0002da6c869e84f4367ee63f028d6ec02466d19feea2993"
  license "MIT"
  head "https://github.com/wp-cli/wp-cli.git", branch: "main"

  deny_network_access!

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "2900ffbee97c30a6cec327547c82642e8e264051036bbf6734698ee59ad6db5a"
  end

  def install
    bash_completion.install "utils/wp-completion.bash" => "wp"
  end

  test do
    assert_match "-F _wp_complete",
      shell_output("bash -c 'source #{bash_completion}/wp && complete -p wp'")
  end
end
