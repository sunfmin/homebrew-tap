class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.203/slimfit-0.1.203-macos-universal.tar.gz"
  sha256 "25149f24bb56ed79688f6b180164021ffddf8252f46420a0c023f2aa6cca69c5"
  version "0.1.203"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
