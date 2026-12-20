class Vx < Formula
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"
  version "0.3.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/tranvix0910/vixist/releases/download/v0.3.0/vx-v0.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "cca7ab8df3ba8b76f7b407699a50478e672c66eb1742bd754634f3d2aaf66b49"
  else
    url "https://github.com/tranvix0910/vixist/releases/download/v0.3.0/vx-v0.3.0-x86_64-apple-darwin.tar.gz"
    sha256 "6b2a8f3818466cfcfb86a90f89c48ba184a73880bcac87e90922f78e974a7780"
  end

  def install
    bin.install "vx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vx --version")
  end
end
