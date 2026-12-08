class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.85/docfit-0.1.85-macos-universal.tar.gz"
  sha256 "e80614da5cd659a3805e6468bc7ed71731dfcf699a9b6e41dcaa83769c918371"
  version "0.1.85"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
