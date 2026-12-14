class FactoriumOrca < Formula
  # audience: agent
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.7/factorium-orca-0.1.7-macos-arm64.tar.gz"
  sha256 "5384c3f3b24f062f5f46c47b68cf8804e341d097f87b2c162ca6759c87aa5178"
  version "0.1.7"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
