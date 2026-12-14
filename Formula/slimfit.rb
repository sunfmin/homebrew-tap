class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.206/slimfit-0.1.206-macos-universal.tar.gz"
  sha256 "c334327fa309f67cc1d231df26fd6e1def6db3d559b6321b4d35b08512a0fb80"
  version "0.1.206"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
