class FactoriumRex < Formula
  desc "factorium-rex"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.6/factorium-rex-0.1.6-macos-arm64.tar.gz"
  sha256 "d5f0cb29ca695dff63b55dafb0d6f034ff62d174f4f02987abd84ce289d0c29f"
  version "0.1.6"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
