class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.68/docfit-0.1.68-macos-universal.tar.gz"
  sha256 "3be1c1b7697fc9840687c40b41818504ea5cb97a4c089a613caf486eafcfa492"
  version "0.1.68"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
