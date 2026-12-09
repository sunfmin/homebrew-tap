class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.97/docfit-0.1.97-macos-universal.tar.gz"
  sha256 "9fc5be34cdbbf2c08e27c82bad56a5efd77e3c65ef157e8b450548465ac74fbf"
  version "0.1.97"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
