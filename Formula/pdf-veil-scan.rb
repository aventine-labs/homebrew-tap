class PdfVeilScan < Formula
  desc "Zero-dependency safe Rust scanner for PDF prompt injections and hidden layers"
  homepage "https://github.com/aventine-labs/pdf-veil-scan"
  version "0.2.1"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/pdf-veil-scan/releases/download/v0.2.1/pdf-veil-scan-darwin-arm64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_DARWIN_ARM64"
    else
      url "https://github.com/aventine-labs/pdf-veil-scan/releases/download/v0.2.1/pdf-veil-scan-darwin-x86_64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_DARWIN_X86_64"
    end
  end

  on_linux do
    url "https://github.com/aventine-labs/pdf-veil-scan/releases/download/v0.2.1/pdf-veil-scan-linux-x86_64-musl.tar.gz"
    sha256 "PENDING_RELEASE_SHA256_LINUX_X86_64"
  end

  def install
    bin.install "pdf-veil-scan"
  end

  test do
    assert_match "pdf-veil-scan 0.2.1", shell_output("#{bin}/pdf-veil-scan --version")
  end
end
