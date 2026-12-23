class AegisSca < Formula
  desc "Zero-dependency local-first OSV, OpenSSF MAL-*, CISA KEV, and EPSS mmap SCA CLI"
  homepage "https://github.com/aventine-labs/aegis-sca"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/aventine-labs/aegis-sca/releases/download/v0.1.0/aegis-sca-darwin-arm64.tar.gz"
    sha256 "PENDING_RELEASE_SHA256_DARWIN_ARM64"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/aegis-sca/releases/download/v0.1.0/aegis-sca-linux-aarch64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_AARCH64"
    else
      url "https://github.com/aventine-labs/aegis-sca/releases/download/v0.1.0/aegis-sca-linux-x86_64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_X86_64"
    end
  end

  def install
    bin.install "aegis-sca"
  end

  test do
    assert_match "aegis-sca 0.1.0", shell_output("#{bin}/aegis-sca --version")
  end
end
