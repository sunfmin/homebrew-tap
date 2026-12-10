class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.114/stablehand-0.1.114-macos-universal.tar.gz"
  sha256 "399d09c18c10bc5206a8a240584d8da406568aee656e7871bcc16907b35c97de"
  version "0.1.114"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
