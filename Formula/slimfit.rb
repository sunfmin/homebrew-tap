class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.124/slimfit-0.1.124-macos-universal.tar.gz"
  sha256 "6196b50d877747e149bba7ce0bba9a9fe780f08b720f9e3e0e7db66307a36933"
  version "0.1.124"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
