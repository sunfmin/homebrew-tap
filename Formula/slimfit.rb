class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.132/slimfit-0.1.132-macos-universal.tar.gz"
  sha256 "485610377dea6e8cc88dd53a2c0f978e79f8fe6e6fa6e40442a283470c78cee0"
  version "0.1.132"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
