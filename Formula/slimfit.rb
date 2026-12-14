class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.199/slimfit-0.1.199-macos-universal.tar.gz"
  sha256 "f2585cdb524c87225baca0d399cbf08982c69de021cd3bec832b46c399e036cf"
  version "0.1.199"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
