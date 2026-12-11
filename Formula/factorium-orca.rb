class FactoriumOrca < Formula
  desc "factorium-orca"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.1/factorium-orca-0.1.1-macos-arm64.tar.gz"
  sha256 "a4c5fe7e4098a7ff25279ea2c9636341b385cc3b5c64d5cc501b97c58416a89a"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
