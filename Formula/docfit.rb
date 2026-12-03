class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.22/docfit-0.1.22-macos-universal.tar.gz"
  sha256 "07f54ff2554dfd41a5a5894e9ae5d101be4e74d6eaf7920cb7356ff0582ae3f3"
  version "0.1.22"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
