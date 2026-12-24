class AwsCdk < Formula
  desc "AWS Cloud Development Kit - framework for defining AWS infra as code"
  homepage "https://github.com/aws/aws-cdk"
  url "https://registry.npmjs.org/aws-cdk/-/aws-cdk-2.1152.0.tgz"
  sha256 "1a70dbbb0a9a5a3b6285d4e431376290caa6998181ff566b1cb44ebd1c7fd9d3"
  license "Apache-2.0"

  bottle do
    sha256 cellar: :any, x86_64_windows: "cb7ec239034eb48b1864be2c4d80083b1de99bfb4cac8c92d6630ab178d82d71"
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
