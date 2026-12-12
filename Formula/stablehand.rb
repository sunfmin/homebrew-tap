class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.130/stablehand-0.1.130-macos-universal.tar.gz"
  sha256 "53a8c7b8ea4b741bc41e11375e518fd8fee80d99a42c69510b75dea462932c80"
  version "0.1.130"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
