class SpeculaFlame < Formula
  desc "Zero-dependency Linux PMU profiler, 128B false-sharing crucible & differential flamegraph gate"
  homepage "https://github.com/aventine-labs/specula-flame"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/aventine-labs/specula-flame/releases/download/v0.1.0/specula-flame-darwin-arm64.tar.gz"
    sha256 "PENDING_RELEASE_SHA256_DARWIN_ARM64"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/specula-flame/releases/download/v0.1.0/specula-flame-linux-aarch64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_AARCH64"
    else
      url "https://github.com/aventine-labs/specula-flame/releases/download/v0.1.0/specula-flame-linux-x86_64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_X86_64"
    end
  end

  def install
    bin.install "specula-flame"
  end

  test do
    assert_match "specula-flame 0.1.0", shell_output("#{bin}/specula-flame --version")
  end
end
