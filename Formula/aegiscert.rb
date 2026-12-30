class Aegiscert < Formula
  desc "Standalone Rocq-verified offline verifier for .acert, LRAT, VIPR, Metamath, DSSE, Lean 4 & locked specs"
  homepage "https://github.com/aventine-labs/aegiscert"
  version "1.2.0"
  license "Apache-2.0"

  depends_on "openssl@3"

  on_macos do
    url "https://github.com/aventine-labs/aegiscert/releases/download/v1.2.0/aegiscert-darwin-arm64.tar.gz"
    sha256 "4bc2a258802152682a03f3ab673e0c965f95af02012ecf65e9fd5c21872709de"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/aegiscert/releases/download/v1.2.0/aegiscert-linux-aarch64.tar.gz"
      sha256 "0c4ee39465fdd4e422f757c827321042f597b8d0e54a943728685db85bf9855e"
    else
      url "https://github.com/aventine-labs/aegiscert/releases/download/v1.2.0/aegiscert-linux-x86_64.tar.gz"
      sha256 "81c675969c2b2a7c1b47f9d0fbe4a8855aa2c0db52b4f47828cf3555ca81d48d"
    end
  end

  def install
    bin.install "aegiscert"
  end

  test do
    assert_match "VERIFIED_UNSAT", shell_output("#{bin}/aegiscert self-test --json")
  end
end
