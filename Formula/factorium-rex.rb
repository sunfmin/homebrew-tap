class FactoriumRex < Formula
  desc "factorium-rex"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.1/factorium-rex-0.1.1-macos-arm64.tar.gz"
  sha256 "368dff3a80ed25a6aeadcbf362955f3101a2c86e4535d2aada728b222e72c4be"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
