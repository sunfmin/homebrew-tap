class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.163/slimfit-0.1.163-macos-universal.tar.gz"
  sha256 "cab94d564a1e9da95a0c2d7bd60dfa932d417947613bb746a23ce2070374edc0"
  version "0.1.163"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
