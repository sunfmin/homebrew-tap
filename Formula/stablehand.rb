class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.123/stablehand-0.1.123-macos-universal.tar.gz"
  sha256 "5db9affb444e30834f0bb1c7632515def53a3fc43e1650dc34f0596457a38637"
  version "0.1.123"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
