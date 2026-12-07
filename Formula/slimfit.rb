class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.131/slimfit-0.1.131-macos-universal.tar.gz"
  sha256 "2b45c6ebbb752282dc188760bf09b885f93620619e3069eb17191185e4ab6147"
  version "0.1.131"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
