class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.180/slimfit-0.1.180-macos-universal.tar.gz"
  sha256 "490f9c6597924304b47a091028f3e50ffe0f1c1bbace1f7cf5d84eed4a7c5524"
  version "0.1.180"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
