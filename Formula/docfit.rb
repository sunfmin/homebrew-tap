class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.14/docfit-0.1.14-macos-universal.tar.gz"
  sha256 "5ca0ec8009bad95e828cac150c68f52d169a48328a0d63657f2e09f352d4a7f4"
  version "0.1.14"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
