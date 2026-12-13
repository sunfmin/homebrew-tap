class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.189/slimfit-0.1.189-macos-universal.tar.gz"
  sha256 "ffb5789332a1b07b1154363fb235d13d4fa2b41a3c169d98897672794fec6c89"
  version "0.1.189"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
