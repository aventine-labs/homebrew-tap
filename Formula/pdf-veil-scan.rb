class PdfVeilScan < Formula
  desc "Zero-dependency safe Rust scanner for PDF prompt injections and hidden layers"
  homepage "https://github.com/aventine-labs/pdf-veil-scan"
  version "0.2.1"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/pdf-veil-scan/releases/download/v0.2.1/pdf-veil-scan-darwin-arm64.tar.gz"
      sha256 "b9820949fe2f2d7eff775034e4f0fa2319850a2035bad8111d2a7caf5f1dc130"
    else
      url "https://github.com/aventine-labs/pdf-veil-scan/releases/download/v0.2.1/pdf-veil-scan-darwin-x86_64.tar.gz"
      sha256 "73ef6c9b9a7fc7e19c8ff072320315bf4f4b1d59d2110beed3356f320d61bf26"
    end
  end

  on_linux do
    url "https://github.com/aventine-labs/pdf-veil-scan/releases/download/v0.2.1/pdf-veil-scan-linux-x86_64-musl.tar.gz"
    sha256 "01641963875f2ce292c9520e5dadad16bf6a9d697f4e398b1aca125c9a3db553"
  end

  def install
    bin.install "pdf-veil-scan"
  end

  test do
    assert_match "pdf-veil-scan 0.2.1", shell_output("#{bin}/pdf-veil-scan --version")
  end
end
