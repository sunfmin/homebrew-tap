class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.98/stablehand-0.1.98-macos-universal.tar.gz"
  sha256 "d406b38aace02aa81755ee12f7105358a243b801ca36756ec0d77b4848a64263"
  version "0.1.98"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
