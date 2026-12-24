class Aegiscert < Formula
  desc "Standalone Rocq-verified offline verifier for .acert, LRAT, VIPR, Metamath, DSSE, Lean 4 & locked specs"
  homepage "https://github.com/aventine-labs/aegiscert"
  version "1.2.0"
  license "Apache-2.0"

  depends_on "openssl@3"

  on_macos do
    url "https://github.com/aventine-labs/aegiscert/releases/download/v1.2.0/aegiscert-darwin-arm64.tar.gz"
    sha256 "PENDING_RELEASE_SHA256_DARWIN_ARM64"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/aegiscert/releases/download/v1.2.0/aegiscert-linux-aarch64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_AARCH64"
    else
      url "https://github.com/aventine-labs/aegiscert/releases/download/v1.2.0/aegiscert-linux-x86_64.tar.gz"
      sha256 "PENDING_RELEASE_SHA256_LINUX_X86_64"
    end
  end

  def install
    bin.install "aegiscert"
  end

  test do
    assert_match "VERIFIED_UNSAT", shell_output("#{bin}/aegiscert self-test --json")
  end
end
