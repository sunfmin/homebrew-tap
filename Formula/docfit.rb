class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.99/docfit-0.1.99-macos-universal.tar.gz"
  sha256 "7c5102992aa4e00207671a5c70d932cce17d7fc75196dc6a98c545b68cbfb612"
  version "0.1.99"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
