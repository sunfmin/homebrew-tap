class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.86/docfit-0.1.86-macos-universal.tar.gz"
  sha256 "a4ce5aa1a8eee22d8e56089f22042d5fab4d38355ef16d97093610006f831269"
  version "0.1.86"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
