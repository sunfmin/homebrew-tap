class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.119/slimfit-0.1.119-macos-universal.tar.gz"
  sha256 "21da42ee248d267ae6638368ee057bbf88eb53353af31348ce792cf1d7f4c838"
  version "0.1.119"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
