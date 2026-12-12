class FactoriumRex < Formula
  desc "factorium-rex"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.5/factorium-rex-0.1.5-macos-arm64.tar.gz"
  sha256 "8149310210f5c3f2e373125bf57a3faefe86993b537fd7d44e50038e95f2f292"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
