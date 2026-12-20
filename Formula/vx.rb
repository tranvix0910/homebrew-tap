class Vx < Formula
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"
  version "0.3.1"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/tranvix0910/vixist/releases/download/v0.3.1/vx-v0.3.1-aarch64-apple-darwin.tar.gz"
    sha256 "9ae7e10d26e9bcfba855a232f20e79d97558a82edd1c7955a621d0716a545721"
  else
    url "https://github.com/tranvix0910/vixist/releases/download/v0.3.1/vx-v0.3.1-x86_64-apple-darwin.tar.gz"
    sha256 "e2e9bf682c782f828481f0295590eed8bdee1a1d35dc50d00d36ce0a5293fced"
  end

  def install
    bin.install "vx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vx --version")
  end
end
