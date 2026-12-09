class Ktlint < Formula
  desc "Anti-bikeshedding Kotlin linter with built-in formatter"
  homepage "https://ktlint.github.io/"
  url "https://github.com/ktlint/ktlint/releases/download/2.0.0/ktlint-2.0.0.zip"
  sha256 "e3d007d6140127f5323a9c8ddc619ce95ababab3868f87998371cef75ee3b1f6"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    sha256 cellar: :any, x86_64_windows: "87323b0bb0fcb9cf6330b8f82de45ae665af6711ca8ab8bd75d535bdc5dbf3fe"
  end

  depends_on "openjdk"

  deny_network_access!

  def install
    libexec.install "bin/ktlint"
    (libexec/"ktlint").chmod 0755
    (bin/"ktlint").write_env_script libexec/"ktlint", Language::Java.java_home_env
  end

  test do
    (testpath/"Main.kt").write <<~KOTLIN
      fun main( )
    KOTLIN

    (testpath/"Out.kt").write <<~KOTLIN
      fun main()
    KOTLIN

    system bin/"ktlint", "-F", "Main.kt"
    assert_equal shell_output("cat Main.kt"), shell_output("cat Out.kt")
  end
end
