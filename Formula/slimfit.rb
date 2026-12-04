class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.82/slimfit-0.1.82-macos-universal.tar.gz"
  sha256 "ecfe04cb3d020d66473661cddce7a2b080c679408affd3fa5623d8e8c78234e8"
  version "0.1.82"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
