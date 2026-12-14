class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.202/slimfit-0.1.202-macos-universal.tar.gz"
  sha256 "f3ca3ba6d07ad3eabf49d709068efe1990ff3b35430c08f18423cc8a85e11c25"
  version "0.1.202"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
