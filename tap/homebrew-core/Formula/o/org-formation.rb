class OrgFormation < Formula
  desc "Infrastructure as Code (IaC) tool for AWS Organizations"
  homepage "https://github.com/org-formation/org-formation-cli"
  url "https://registry.npmjs.org/aws-organization-formation/-/aws-organization-formation-1.0.17.tgz"
  sha256 "347b3b10690569cbd36104ea612f0de9b9092afd0e81115818f648f68235ec4a"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "4a122283cd95b7ee2a319f5c326e09b7180618f11abc18979a883c0f16952ef7"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/org-formation --version")

    ENV["AWS_REGION"] = "us-east-1"
    ENV["AWS_ACCESS_KEY_ID"] = "test"
    ENV["AWS_SECRET_ACCESS_KEY"] = "test"

    output = shell_output("#{bin}/org-formation init test-init 2>&1", 1)
    assert_match "The security token included in the request is invalid", output
  end
end
