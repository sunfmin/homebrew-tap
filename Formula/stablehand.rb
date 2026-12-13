class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.133/stablehand-0.1.133-macos-universal.tar.gz"
  sha256 "36ad9038e456d8e53e4fa94a1ea3e3e6f6443a60c148e3fec4d8ae9e5826fc61"
  version "0.1.133"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
