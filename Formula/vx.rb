class Vx < Formula
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"
  version "0.3.2"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/tranvix0910/vixist/releases/download/v0.3.2/vx-v0.3.2-aarch64-apple-darwin.tar.gz"
    sha256 "972dfe3e6e9cce1ba149222ff6c93335fce8d6ad1e652a49e458742795df33ac"
  else
    url "https://github.com/tranvix0910/vixist/releases/download/v0.3.2/vx-v0.3.2-x86_64-apple-darwin.tar.gz"
    sha256 "061f36eb6bbb17758a64598a54045181b3020592e5d87dbc32952d5389be2e45"
  end

  def install
    bin.install "vx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vx --version")
  end
end
