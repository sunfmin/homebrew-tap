class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.33/stablehand-0.1.33-macos-universal.tar.gz"
  sha256 "b15549b1c1ac08064aff530543c0fb79ff1a7fa6bc52ca0f029d7432b09c2e2b"
  version "0.1.33"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
