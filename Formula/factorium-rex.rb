class FactoriumRex < Formula
  desc "factorium-rex"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.2/factorium-rex-0.1.2-macos-arm64.tar.gz"
  sha256 "d2462325af82f79c980eaf78880629f81415200cc988640fb86a3c4cfbd21551"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
