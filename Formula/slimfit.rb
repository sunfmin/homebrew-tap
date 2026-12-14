class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.209/slimfit-0.1.209-macos-universal.tar.gz"
  sha256 "3fc70312df43f38d8003898cc80a34cd2e47a4aa46a2b4d9e2f438a064d5a477"
  version "0.1.209"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
