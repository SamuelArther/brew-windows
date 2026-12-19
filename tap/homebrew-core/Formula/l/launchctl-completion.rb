class LaunchctlCompletion < Formula
  desc "Bash completion for Launchctl"
  homepage "https://github.com/CamJN/launchctl-completion"
  url "https://github.com/CamJN/launchctl-completion/archive/refs/tags/v2.1.tar.gz"
  sha256 "f3059bdfe96fef9a52fdf94a02e31faa86d234e748188e236d7f7d7684c974ce"
  license "MIT"

  deny_network_access!

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "cf49078c4ced5e6a454fe314650a9e49cd12526dffe2ff639a94facb60eb9e4e"
  end

  def install
    bash_completion.install "launchctl-completion.sh" => "launchctl"
  end

  test do
    assert_match "-F _launchctl",
                 shell_output("bash -c 'source #{bash_completion}/launchctl && complete -p launchctl'")
  end
end
