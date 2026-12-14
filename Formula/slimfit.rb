class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.200/slimfit-0.1.200-macos-universal.tar.gz"
  sha256 "8a46e7b700aa4496cbd91566653647b52070940fd5e448a55b4cba893c6df1c4"
  version "0.1.200"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
