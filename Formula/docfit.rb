class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.13/docfit-0.1.13-macos-universal.tar.gz"
  sha256 "f0bfcf5a14e0a27c3cdf939cbd8abc09eddb7c2dd335d0ef73cee6089c99ffd2"
  version "0.1.13"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
