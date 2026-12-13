class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.114/docfit-0.1.114-macos-universal.tar.gz"
  sha256 "1be5022b5a4aec10602d280acaac6bbd7d98ef9fe4195df26af33ad2418641e8"
  version "0.1.114"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
