class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.112/stablehand-0.1.112-macos-universal.tar.gz"
  sha256 "df9ebd21b652b5a9a5a2f4fea645bddfc5130403b076a14661a3cb3a8d9c985f"
  version "0.1.112"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
