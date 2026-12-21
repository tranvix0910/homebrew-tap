class Vx < Formula
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"
  version "0.4.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/tranvix0910/vixist/releases/download/v0.4.0/vx-v0.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "51a4f150aa629b6d5cfe1477776d0713cf8a8144ba193d23ac90d64d4a385350"
  else
    url "https://github.com/tranvix0910/vixist/releases/download/v0.4.0/vx-v0.4.0-x86_64-apple-darwin.tar.gz"
    sha256 "2ec298c3a25d425a779bac44ccdc83426f2004e47c38417aac381d6353ca6a49"
  end

  def install
    bin.install "vx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vx --version")
  end
end
