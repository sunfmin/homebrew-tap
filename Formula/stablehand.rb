class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.110/stablehand-0.1.110-macos-universal.tar.gz"
  sha256 "25c6d7a827d6aa7e40df71d7636dd79662ad00494bb23b0ce08b7772700247e2"
  version "0.1.110"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
