class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.192/slimfit-0.1.192-macos-universal.tar.gz"
  sha256 "d03f51c50f9092fe026b6b7998ef8ca5db5d5563a716fa639abc04547a0c8105"
  version "0.1.192"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
