class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.93/docfit-0.1.93-macos-universal.tar.gz"
  sha256 "df31f7bc2045a98b413ffa3038f8dc43516ce746ee53e5900a8d17a1efad9108"
  version "0.1.93"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
