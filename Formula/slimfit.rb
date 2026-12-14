class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.201/slimfit-0.1.201-macos-universal.tar.gz"
  sha256 "bdec973a24318ea0539a4b3f10fa9b8ef858f941c3451dc486744d1ee0cab6f8"
  version "0.1.201"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
