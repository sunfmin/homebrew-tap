class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.107/docfit-0.1.107-macos-universal.tar.gz"
  sha256 "d68fb88a25d6be4ccee1103a046883efe7a933f5a7d5dde95ed5540f5bf626a4"
  version "0.1.107"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
