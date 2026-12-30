class AegisSca < Formula
  desc "Zero-dependency local-first OSV, OpenSSF MAL-*, CISA KEV, and EPSS mmap SCA CLI"
  homepage "https://github.com/aventine-labs/aegis-sca"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/aventine-labs/aegis-sca/releases/download/v0.1.0/aegis-sca-darwin-arm64.tar.gz"
    sha256 "dd1fa5b4168a92722d54cc1426184fc5aab12750571a6630dd3e9d2f64b47ff7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/aegis-sca/releases/download/v0.1.0/aegis-sca-linux-aarch64.tar.gz"
      sha256 "32106aa6e3c7d6787c489b50a3c0e06b48e93723f0a278651f9fdea0838369dd"
    else
      url "https://github.com/aventine-labs/aegis-sca/releases/download/v0.1.0/aegis-sca-linux-x86_64.tar.gz"
      sha256 "60cbe54a75fd8cf3863b47f3dbe99889e831049a3e9c324423a9688d19797cd1"
    end
  end

  def install
    bin.install "aegis-sca"
  end

  test do
    assert_match "aegis-sca 0.1.0", shell_output("#{bin}/aegis-sca --version")
  end
end
