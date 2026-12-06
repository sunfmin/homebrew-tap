class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.66/stablehand-0.1.66-macos-universal.tar.gz"
  sha256 "816ac42e168ed20096d57f4a6b90029338af9d9ea30c08aa088fe58417e7151c"
  version "0.1.66"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
