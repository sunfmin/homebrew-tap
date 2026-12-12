class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.109/docfit-0.1.109-macos-universal.tar.gz"
  sha256 "a65c130aceefceb78fc094c67b0fde8a39139d4a87576f4bb6e0c04d80e276c1"
  version "0.1.109"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
