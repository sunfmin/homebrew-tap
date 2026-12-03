class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.18/docfit-0.1.18-macos-universal.tar.gz"
  sha256 "62a21e998979843a180b60ec85358e714bcdf2cea0ff8b151945aca8341e1618"
  version "0.1.18"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
