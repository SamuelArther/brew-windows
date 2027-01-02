class Spoa < Formula
  desc "SIMD partial order alignment tool/library"
  homepage "https://github.com/rvaser/spoa"
  url "https://github.com/rvaser/spoa/archive/refs/tags/4.1.6.tar.gz"
  sha256 "5c69a2329456f9d7f611eccddf5cc8e85414a2f2ad23b539f77140919ba0da27"
  license "MIT"
  compatibility_version 1

  bottle do
    sha256 cellar: :any_skip_relocation, x86_64_windows: "11c0c071259de0a3ec867534d9c66629e94b49495151718354edcd22bca4cee0"
  end

  depends_on "cmake" => :build

  on_linux do
    depends_on "zlib-ng-compat"
  end

  resource "bioparser" do
    url "https://github.com/rvaser/bioparser/archive/refs/tags/3.1.0.tar.gz"
    sha256 "ddb48cb456c72cf2955adf056c9204caf65483ec0a5bbba47389bc30ed9fdd05"

    livecheck do
      url "https://raw.githubusercontent.com/rvaser/spoa/refs/tags/#{LATEST_VERSION}/CMakeLists.txt"
      regex(%r{rvaser/bioparser\s+GIT_TAG\s+v?(\d+(?:\.\d+)+)}i)
    end
  end

  resource "biosoup" do
    url "https://github.com/rvaser/biosoup/archive/refs/tags/0.11.0.tar.gz"
    sha256 "e4addc3965ca9291535a131c07ef958a98e779ef1375d38d354536df66e16cd4"

    livecheck do
      url "https://raw.githubusercontent.com/rvaser/spoa/refs/tags/#{LATEST_VERSION}/CMakeLists.txt"
      regex(%r{rvaser/biosoup\s+GIT_TAG\s+v?(\d+(?:\.\d+)+)}i)
    end
  end

  deny_network_access!

  def install
    resources.each do |r|
      ENV.append_path "CMAKE_PREFIX_PATH", buildpath/"stage"
      r.stage do
        system "cmake", "-S", ".", "-B", "build",
                        "-D#{r.name}_build_tests=OFF",
                        *std_cmake_args(install_prefix: buildpath/"stage")
        system "cmake", "--build", "build"
        system "cmake", "--install", "build"
      end
    end

    args = %w[
      -DBUILD_SHARED_LIBS=ON
      -Dspoa_build_tests=OFF
    ]
    args << "-DCMAKE_INSTALL_RPATH=#{rpath}" if OS.mac?

    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
    pkgshare.install "test/data"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spoa --version")

    output = shell_output("#{bin}/spoa #{pkgshare}/data/sample.fastq.gz")
    assert_match ">Consensus", output
  end
end
