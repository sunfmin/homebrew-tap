class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.91/docfit-0.1.91-macos-universal.tar.gz"
  sha256 "30e9b7a8b797aa9957e9e2ab57d5994b715f25b5eaa6ae72753fed6c4a2f6f7a"
  version "0.1.91"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
