class GdriveDownloader < Formula
  desc "Download a gdrive folder or file easily, shell ftw"
  homepage "https://github.com/Akianonymus/gdrive-downloader"
  url "https://github.com/Akianonymus/gdrive-downloader/archive/refs/tags/v2.0.tar.gz"
  sha256 "0c9cccf7c10b02b31fd1e8b40b8c68b6d2cce34bc1534c7732024a21d637d273"
  license "Unlicense"
  head "https://github.com/Akianonymus/gdrive-downloader.git", branch: "master"

  bottle do
    sha256 cellar: :any, x86_64_windows: "2ba727762e45b9127589e2d8e587d90238f79c0d29993fcba2e82635d6f111cb"
  end

  on_macos do
    depends_on "bash"
  end

  deny_network_access!

  def install
    bin.install "release/gdl"
  end

  test do
    assert_match "No valid arguments provided, use -h/--help flag to see usage.", shell_output("#{bin}/gdl")
  end
end
