class Vx < Formula
  desc "Inspect and clean packages, caches and build artifacts"
  homepage "https://github.com/tranvix0910/vixist"
  version "0.1.0"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/tranvix0910/vixist/releases/download/v0.1.0/vx-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "7de795182c988b1be1fd78fcc74f46fbead2daab54777b24f4b5e3320f7822e5"
  else
    url "https://github.com/tranvix0910/vixist/releases/download/v0.1.0/vx-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "aeec3a0777f2c91f93c6d861bcc1c7905b42093066a3d7ce8a91c033632644ab"
  end

  def install
    bin.install "vx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vx --version")
  end
end
