class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.58/stablehand-0.1.58-macos-universal.tar.gz"
  sha256 "bb4e62149dbf118b72ad530c9e70071507f78801f9cc337c17d8501a9228bd3c"
  version "0.1.58"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
