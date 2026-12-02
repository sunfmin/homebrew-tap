class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.69/slimfit-0.1.69-macos-universal.tar.gz"
  sha256 "4cbd28a456b641c7cd28c998eda49bae7d5731f1643ba3dc494efa71cf55e06b"
  version "0.1.69"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
