class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.81/stablehand-0.1.81-macos-universal.tar.gz"
  sha256 "46a04857c38428ef0963feaf612b4c7846c02daefe9dddebc4333d7ce226699e"
  version "0.1.81"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
