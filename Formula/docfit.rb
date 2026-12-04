class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.27/docfit-0.1.27-macos-universal.tar.gz"
  sha256 "8ba41fa9b98441ba5547ba879eef51f5df6726c4c23998aeeab1592d4d7b4553"
  version "0.1.27"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
