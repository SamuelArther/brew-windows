class SerdeGenerate < Formula
  desc "Tool to generate (de)serialization code in multiple languages"
  homepage "https://github.com/serde-tools/serde-reflection"
  url "https://static.crates.io/crates/serde-generate-bin/serde-generate-bin-0.11.0.crate"
  sha256 "0ad0c5824a679dd0c5ac23739deff0c516cffec0186dfc62662ba93004efc262"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    sha256 cellar: :any, x86_64_windows: "88c76b3c12c31392a7ae0ae8f0b745fa5c1c798bd34e79667de45494726b08e0"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    (testpath/"schema.yaml").write <<~YAML
      ---
      Point:
        STRUCT:
          - x: F64
          - y: F64
    YAML

    generated_dir = testpath/"generated"
    system bin/"serdegen",
           "--language", "rust",
           "--target-source-dir", generated_dir,
           "--module-name", "generated_types",
           testpath/"schema.yaml"

    assert_path_exists generated_dir/"generated_types/src/lib.rs"
  end
end
