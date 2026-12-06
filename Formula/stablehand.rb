class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.77/stablehand-0.1.77-macos-universal.tar.gz"
  sha256 "3baf1a180c0c636490f09b1c328516598a4c206fa3365224aa2d67a22cb1252a"
  version "0.1.77"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
