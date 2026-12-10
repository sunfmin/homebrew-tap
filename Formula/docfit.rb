class Docfit < Formula
  desc "Keeps a repo's documents each in its one home, within its budget"
  homepage "https://github.com/sunfmin/docfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v0.1.101/docfit-0.1.101-macos-universal.tar.gz"
  sha256 "3d3d7fdeb0d4f94eac5a2a76334f258b19ccb7e0eff819d8f7d4a8384cf4e4f7"
  version "0.1.101"

  depends_on :macos

  def install
    bin.install "docfit"
  end

  test do
    assert_equal "docfit #{version}", shell_output("#{bin}/docfit --version").strip
  end
end
