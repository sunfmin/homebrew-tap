class FactoriumRex < Formula
  desc "factorium-rex"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.7/factorium-rex-0.1.7-macos-arm64.tar.gz"
  sha256 "d59df7d8b000c71cdcb18037e3e75e1cf2fe8bb10f70603e8d76d3e0943b7f8c"
  version "0.1.7"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
