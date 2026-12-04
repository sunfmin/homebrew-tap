class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.87/slimfit-0.1.87-macos-universal.tar.gz"
  sha256 "8fd6c37d54f301b37923508da346a8f52e0f1d85b6a51bbaa429492fc61299dd"
  version "0.1.87"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
