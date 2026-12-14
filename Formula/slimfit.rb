class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.207/slimfit-0.1.207-macos-universal.tar.gz"
  sha256 "24f71203e8edb65242ec1296fe4a4f0957c1259ae03264bd50e3c9447ccf6ac4"
  version "0.1.207"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
