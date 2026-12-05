class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.42/docfit-0.1.42-macos-universal.tar.gz"
  sha256 "7c1285239e33a941cbd5e8f245e37882acfafb97707e79de2cd7f1221db9219f"
  version "0.1.42"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
