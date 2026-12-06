class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.111/slimfit-0.1.111-macos-universal.tar.gz"
  sha256 "f47fdbd4c5284ecf10cf8a7d743a4ab998009dc806d903b976a44fb79faa92d3"
  version "0.1.111"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
