class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.128/stablehand-0.1.128-macos-universal.tar.gz"
  sha256 "a48ac6185fc1b78ddc5cd1925dd43293a882ba36b6c4a180b3f464be62c7d0db"
  version "0.1.128"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
