class SshAudit < Formula
  include Language::Python::Virtualenv

  desc "SSH server & client auditing"
  homepage "https://github.com/jtesta/ssh-audit"
  url "https://files.pythonhosted.org/packages/48/10/99a203e1340421b934ac742c8dcf389940ccb600df2034c6e13443f77033/ssh_audit-4.0.0.tar.gz"
  sha256 "9b3c14433b00b3da30a307bb463a77f83732b5e649383b9c2760b848dce0fd0e"
  license "MIT"
  head "https://github.com/jtesta/ssh-audit.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "2fbdaf9fce9f7c75472b141aef9109a4c1e09eb8f0a103aef9600c756808ec0f"
  end

  depends_on "python@3.15"

  allow_network_access! :build

  def install
    virtualenv_install_with_resources
  end

  test do
    output = shell_output("#{bin}/ssh-audit -nt 0 ssh.github.com", 1)
    assert_match "[exception] cannot connect to ssh.github.com port 22", output

    assert_match "ssh-audit v#{version}", shell_output("#{bin}/ssh-audit -h")
  end
end
