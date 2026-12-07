class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.91/stablehand-0.1.91-macos-universal.tar.gz"
  sha256 "6ff25755c65036dbe32eed7ae609dd066233f8de6ba34718fd9acd470ea11487"
  version "0.1.91"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
