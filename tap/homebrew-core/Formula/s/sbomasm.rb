class Sbomasm < Formula
  desc "Tool to assemble and edit SBOMs"
  homepage "https://github.com/interlynk-io/sbomasm"
  url "https://github.com/interlynk-io/sbomasm/archive/refs/tags/v2.1.3.tar.gz"
  sha256 "6df917962603e1de33ab83e56f9c22391cd519693bfa8b09040ffd7faa999e78"
  license "Apache-2.0"
  head "https://github.com/interlynk-io/sbomasm.git", branch: "main"

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "7971e5394ce84e934bb9033551bdc3475f8ac2127e4fc6452a8c37bb5474a07a"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    commit = build.head? ? Utils.git_head : tap.user
    ldflags = %W[
      -X sigs.k8s.io/release-utils/version.gitVersion=#{version}
      -X sigs.k8s.io/release-utils/version.gitCommit=#{commit}
      -X sigs.k8s.io/release-utils/version.gitTreeState=clean
      -X sigs.k8s.io/release-utils/version.buildDate=#{time.iso8601}
    ]

    system "go", "build", *std_go_args(ldflags:)

    generate_completions_from_executable bin/"sbomasm", shell_parameter_format: :cobra
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbomasm version")

    %w[foo bar].each do |name|
      (testpath/"#{name}.cdx.json").write <<~JSON
        {
          "bomFormat": "CycloneDX",
          "specVersion": "1.6",
          "version": 1,
          "metadata": {
            "component": { "type": "application", "name": "#{name}", "version": "1.0.0" }
          },
          "components": [
            { "type": "library", "name": "lib#{name}", "version": "2.0.0" }
          ]
        }
      JSON
    end

    system bin/"sbomasm", "assemble", "--name=app", "--version=1.0.0", "--type=application",
                          "--output=app.cdx.json", "foo.cdx.json", "bar.cdx.json"
    components = JSON.parse((testpath/"app.cdx.json").read)["components"]
    assert_equal %w[foo bar], components.map { |component| component["name"] }

    output = shell_output "#{bin}/sbomasm edit --subject=document --author='Homebrew (test@brew.sh)' app.cdx.json"
    assert_match '"email": "test@brew.sh"', output
  end
end
