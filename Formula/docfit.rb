class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.35/docfit-0.1.35-macos-universal.tar.gz"
  sha256 "877bbe4410a21c570e143d4721badfc9cdf39cc2c832e7a275863af2786d249f"
  version "0.1.35"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
