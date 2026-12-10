class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.117/stablehand-0.1.117-macos-universal.tar.gz"
  sha256 "5c9af42779f191c15e60c4d35dee2b68988b5327f67a389f059c0da0aa59200b"
  version "0.1.117"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
