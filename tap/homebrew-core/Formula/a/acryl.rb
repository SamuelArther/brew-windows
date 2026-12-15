class Acryl < Formula
  desc "Build agentic apps from plugins: ACRYL Control Center and its launcher"
  homepage "https://acryl.dev"
  url "https://registry.npmjs.org/acryl/-/acryl-0.4.1.tgz"
  sha256 "87ec19670ce89916ef2c4076775e6e970b548f7d4b53623ca6d2df62998f196e"
  license "MIT"

  bottle do
    sha256 cellar: :any, x86_64_windows: "801f4c9fcf6dbc167fd4321941d43c786eaa66647dd1532199e35bcc3cd8ee53"
  end

  depends_on "node"

  deny_network_access!

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acryl --version")

    # The app list starts empty, takes an app folder (one with a blend.yaml) and lists it with its Blend id.
    assert_match "No apps yet", shell_output("#{bin}/acryl apps")
    (testpath/"myapp/blend.yaml").write <<~YAML
      apiVersion: blends.acryl.dev/v1alpha1
      kind: Blueprint
      metadata:
        id: brew.test
        name: Brew Test
        version: 0.1.0
    YAML
    assert_match "Added myapp", shell_output("#{bin}/acryl apps add #{testpath}/myapp")
    assert_match(/myapp\s+ready\s+brew\.test/, shell_output("#{bin}/acryl apps"))
    assert_path_exists testpath/".acryl/control-center-apps.json"
  end
end
