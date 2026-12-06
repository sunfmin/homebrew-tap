class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.58/docfit-0.1.58-macos-universal.tar.gz"
  sha256 "dcc06ab6be449213ef7ee46ea2e544900e7bb8ff5c51074f9e74996fc1aa4b20"
  version "0.1.58"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
