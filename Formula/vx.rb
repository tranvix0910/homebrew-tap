class Vx < Formula
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"
  version "0.4.1"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/tranvix0910/vixist/releases/download/v0.4.1/vx-v0.4.1-aarch64-apple-darwin.tar.gz"
    sha256 "72cfa0b86d54173718cb181f99c3e1b30e75a470c532ce1a380c975061d6340d"
  else
    url "https://github.com/tranvix0910/vixist/releases/download/v0.4.1/vx-v0.4.1-x86_64-apple-darwin.tar.gz"
    sha256 "cdb544deb7c74b6709e93021691194bd81fe8a21ee6c500c1dccd68d776011f5"
  end

  def install
    bin.install "vx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vx --version")
  end
end
