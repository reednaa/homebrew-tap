class Halite < Formula
  desc "High-performance CREATE2 salt mining for Apple Silicon"
  homepage "https://github.com/reednaa/halite"
  url "https://github.com/reednaa/halite/releases/download/v0.1.1/halite-0.1.1-aarch64-apple-darwin.tar.gz"
  version "0.1.1"
  sha256 "897fe4b0d6b335af9bb5e78ccf94009787c47a33016c4349c24e8221f4e6fd41"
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
