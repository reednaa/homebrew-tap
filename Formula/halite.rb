class Halite < Formula
  desc "High-performance CREATE2 salt mining for Apple Silicon"
  homepage "https://github.com/reednaa/halite"
  url "https://github.com/reednaa/halite/releases/download/v0.1.0/halite-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "d688bc37ac58ea1b9d21b94d171d3c8fd8ad7e523fe070d1d35b4acd408915a1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "halite"
  end

  test do
    assert_equal "halite #{version}", shell_output("#{bin}/halite --version").strip
  end
end
