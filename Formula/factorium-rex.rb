class FactoriumRex < Formula
  desc "factorium-rex"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.0/factorium-rex-0.1.0-macos-arm64.tar.gz"
  sha256 "74edf2c50e25862c871d795a4f8ae6c9a78bd58e77a1dd422e1cb803492f6244"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
