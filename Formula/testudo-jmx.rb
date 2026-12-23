class TestudoJmx < Formula
  desc "Zero-JVM native C++20 execution engine for Apache JMeter (.jmx) load plans"
  homepage "https://github.com/aventine-labs/testudo-jmx"
  version "2.0.0"
  license "Apache-2.0"

  depends_on "openssl@3"

  on_macos do
    url "https://github.com/aventine-labs/testudo-jmx/releases/download/v2.0.0/testudo-jmx-darwin-arm64.tar.gz"
    sha256 "PENDING_RELEASE_SHA256_DARWIN_ARM64"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/testudo-jmx/releases/download/v2.0.0/testudo-jmx-linux-aarch64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_AARCH64"
    else
      url "https://github.com/aventine-labs/testudo-jmx/releases/download/v2.0.0/testudo-jmx-linux-x86_64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_X86_64"
    end
  end

  def install
    bin.install "testudo-jmx"
  end

  test do
    assert_match "Testudo-JMX version 2.0.0", shell_output("#{bin}/testudo-jmx --version")
  end
end
