class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.48/stablehand-0.1.48-macos-universal.tar.gz"
  sha256 "46eb70b001f2ff6936dd389046ba47057830b3da28dc11d76bc62bf0932190a6"
  version "0.1.48"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
