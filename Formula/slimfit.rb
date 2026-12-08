class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.151/slimfit-0.1.151-macos-universal.tar.gz"
  sha256 "c6315022a608181eb6f42b91fb3d07723bfe3ef9ccac8d33035555a3122999dd"
  version "0.1.151"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
