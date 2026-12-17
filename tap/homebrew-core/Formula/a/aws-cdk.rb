class AwsCdk < Formula
  desc "AWS Cloud Development Kit - framework for defining AWS infra as code"
  homepage "https://github.com/aws/aws-cdk"
  url "https://registry.npmjs.org/aws-cdk/-/aws-cdk-2.1151.0.tgz"
  sha256 "b1c1c68ece18ea3d8fa24c6a04fe8e72b327fcd2c976fb239e2bdbf2836ed183"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "e8a56a7d74337d0affb3fcb9faa5a70e7a0a2d720223c19f77ec396cc4d8227f"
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
