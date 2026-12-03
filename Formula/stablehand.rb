class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.38/stablehand-0.1.38-macos-universal.tar.gz"
  sha256 "2f07bae2f1e76a46bafcd787d9a3f4c1964c56bc0ac49de9cb6570973086caec"
  version "0.1.38"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
