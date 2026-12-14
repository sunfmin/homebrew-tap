class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.201/slimfit-0.1.201-macos-universal.tar.gz"
  sha256 "b4de2845221e4740dda72fb6881952dee849812132a1b24f5cf4730f3aa1b36d"
  version "0.1.201"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
