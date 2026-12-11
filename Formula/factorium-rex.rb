class FactoriumRex < Formula
  desc "factorium-rex"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.3/factorium-rex-0.1.3-macos-arm64.tar.gz"
  sha256 "0aeb9e99372263fceaf5b1bba5c9b53236edb56b2b7ec946ca9e5d7fd0d514cc"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
