class TestudoJmx < Formula
  desc "Zero-JVM native C++20 execution engine for Apache JMeter (.jmx) load plans"
  homepage "https://github.com/aventine-labs/testudo-jmx"
  version "2.0.0"
  license "Apache-2.0"

  depends_on "openssl@3"

  on_macos do
    url "https://github.com/aventine-labs/testudo-jmx/releases/download/v2.0.0/testudo-jmx-darwin-arm64.tar.gz"
    sha256 "4aa8d5f4efd1955523289366be374228ce002ce696549b7fc64d3c3fe1f9df3c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/testudo-jmx/releases/download/v2.0.0/testudo-jmx-linux-aarch64.tar.gz"
      sha256 "853d03171ff55be831ac21a788340b54548f4c078ea1962b2683c82f403d42ff"
    else
      url "https://github.com/aventine-labs/testudo-jmx/releases/download/v2.0.0/testudo-jmx-linux-x86_64.tar.gz"
      sha256 "788d0274841385588004870062e43d5292097bb92e582a603f95c61ee0bf3270"
    end
  end

  def install
    bin.install "testudo-jmx"
  end

  test do
    assert_match "Testudo-JMX version 2.0.0", shell_output("#{bin}/testudo-jmx --version")
  end
end
