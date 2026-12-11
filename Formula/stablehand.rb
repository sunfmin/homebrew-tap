class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.121/stablehand-0.1.121-macos-universal.tar.gz"
  sha256 "499b84e997d688418c401ec59224e06dc875cf7edaecb66577c92023cb1365d7"
  version "0.1.121"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
