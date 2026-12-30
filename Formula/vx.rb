class Vx < Formula
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"
  version "0.5.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/tranvix0910/vixist/releases/download/v0.5.0/vx-v0.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "c89d8b7328f9379bd820f4013ef7f4e0d2dc0942fac72f1aa2606902f81fcbdc"
  else
    url "https://github.com/tranvix0910/vixist/releases/download/v0.5.0/vx-v0.5.0-x86_64-apple-darwin.tar.gz"
    sha256 "ab21f588e17e115fd07e938ddc3c11fd45713e52037e890772ced7ae5963b62d"
  end

  def install
    bin.install "vx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vx --version")
  end
end
