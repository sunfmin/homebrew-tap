class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.198/slimfit-0.1.198-macos-universal.tar.gz"
  sha256 "cec2ee1bbcbaf1159422bf84aef948948f9ece7ffc3efe55018bcdd76b268c03"
  version "0.1.198"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
