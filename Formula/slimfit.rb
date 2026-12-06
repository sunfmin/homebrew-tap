class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.112/slimfit-0.1.112-macos-universal.tar.gz"
  sha256 "5a900fa66f46daf7bca13b4e83e820e865d933e34e58ef5ef09b982e6434b93d"
  version "0.1.112"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
