class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.89/slimfit-0.1.89-macos-universal.tar.gz"
  sha256 "c36956013e1d5f04601ccfe10a9454f1c7ccb87130844cf5f575bb0133f792dc"
  version "0.1.89"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
