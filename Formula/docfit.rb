class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.60/docfit-0.1.60-macos-universal.tar.gz"
  sha256 "ff8f7c94a0d5b59d27e14b877f6c7dd18643a7bfa5978003ab571638fa7a6f69"
  version "0.1.60"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
