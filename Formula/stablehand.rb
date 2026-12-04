class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.44/stablehand-0.1.44-macos-universal.tar.gz"
  sha256 "d8d90eed9af3edfdfe176562f9502ea8f859f9884fc33a2ba1a7092419519ab2"
  version "0.1.44"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
