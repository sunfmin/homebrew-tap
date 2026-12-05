class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.54/stablehand-0.1.54-macos-universal.tar.gz"
  sha256 "ca085b1c2fda91e5f27a1a883a330627425762226176392dab0420fd57a96919"
  version "0.1.54"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
