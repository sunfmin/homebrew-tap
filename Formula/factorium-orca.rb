class FactoriumOrca < Formula
  desc "factorium-orca"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.4/factorium-orca-0.1.4-macos-arm64.tar.gz"
  sha256 "97ee0555dace5752daa1bbc5805675453cd1553a3e9f0129d92ccfd698453277"
  version "0.1.4"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
