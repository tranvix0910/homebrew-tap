class Vx < Formula
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"
  version "0.2.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/tranvix0910/vixist/releases/download/v0.2.0/vx-v0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "9512945ee92bed05739111cd9ac8c2eeb03650666f810667a7e1facfa8066c36"
  else
    url "https://github.com/tranvix0910/vixist/releases/download/v0.2.0/vx-v0.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "701695753a65122bb84209dfe7ce79603a486c3b74a0e1c5d1507f4ada83506f"
  end

  def install
    bin.install "vx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vx --version")
  end
end
