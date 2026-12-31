class AwsCdk < Formula
  desc "AWS Cloud Development Kit - framework for defining AWS infra as code"
  homepage "https://github.com/aws/aws-cdk"
  url "https://registry.npmjs.org/aws-cdk/-/aws-cdk-2.1153.0.tgz"
  sha256 "9f9788b59b9f0915502f4a863ef7e1acff3734b7e2b3e40b11c6de64aac2fcba"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "88b942bf0ba7422b35eeeb81c2183f8cb3284a12b6fbc52ef4da01f9172369ce"
  end

  depends_on "node"

  allow_network_access! :test

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    # `cdk init` cannot be run in a non-empty directory
    mkdir "testapp" do
      shell_output("#{bin}/cdk init app --language=javascript")
      list = shell_output("#{bin}/cdk list")
      cdkversion = shell_output("#{bin}/cdk --version")
      assert_match "TestappStack", list
      assert_match version.to_s, cdkversion
    end
  end
end
