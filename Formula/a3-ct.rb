class A3Ct < Formula
  desc "Zero-dependency compiled-binary constant-time crypto verifier (x86-64/ARM64 disasm + dudect)"
  homepage "https://github.com/aventine-labs/a3-ct"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/aventine-labs/a3-ct/releases/download/v0.1.0/a3-ct-darwin-arm64.tar.gz"
    sha256 "eaf6a5159bf832c872ee372d15f69b45901b00131aac149a8802fb9999ec9705"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aventine-labs/a3-ct/releases/download/v0.1.0/a3-ct-linux-aarch64.tar.gz"
      sha256 "96d777da6439ecc5ef152f2afca06a384b461376e743f81c72e704c4831fbb17"
    else
      url "https://github.com/aventine-labs/a3-ct/releases/download/v0.1.0/a3-ct-linux-x86_64.tar.gz"
      sha256 "514ab7a65c4406a173c139edb6a4d0c8f1a753d3bb3935779ebc75bfedcc9548"
    end
  end

  def install
    bin.install "a3-ct"
  end

  test do
    assert_match "a3-ct 0.1.0", shell_output("#{bin}/a3-ct --version")
  end
end
