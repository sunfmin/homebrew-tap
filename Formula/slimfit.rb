class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.174/slimfit-0.1.174-macos-universal.tar.gz"
  sha256 "d889063d549c56e5cb48e4b65787e39d3076ce5a7307b26af72f95b52558167f"
  version "0.1.174"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
