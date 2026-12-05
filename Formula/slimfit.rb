class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.99/slimfit-0.1.99-macos-universal.tar.gz"
  sha256 "d9b212794fa41746445a4f1c733cb52e92269f3ce71d6453609554e17702dec6"
  version "0.1.99"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
