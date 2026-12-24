class A3Ct < Formula
  desc "Zero-dependency compiled-binary constant-time crypto verifier (x86-64/ARM64 disasm + dudect)"
  homepage "https://github.com/aventine-labs/a3-ct"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/aventine-labs/a3-ct/releases/download/v0.1.0/a3-ct-darwin-arm64.tar.gz"
    sha256 "PENDING_RELEASE_SHA256_DARWIN_ARM64"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/a3-ct/releases/download/v0.1.0/a3-ct-linux-aarch64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_AARCH64"
    else
      url "https://github.com/aventine-labs/a3-ct/releases/download/v0.1.0/a3-ct-linux-x86_64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_X86_64"
    end
  end

  def install
    bin.install "a3-ct"
  end

  test do
    assert_match "a3-ct 0.1.0", shell_output("#{bin}/a3-ct --version")
  end
end
