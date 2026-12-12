class FactoriumRex < Formula
  desc "factorium-rex"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.4/factorium-rex-0.1.4-macos-arm64.tar.gz"
  sha256 "73868ad2bd8c5d98d68d2c494df8bda16b2b723e719b69e20271af71405fc069"
  version "0.1.4"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
