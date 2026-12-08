class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.103/stablehand-0.1.103-macos-universal.tar.gz"
  sha256 "bd0f0a283505e9dcfbbc487e9c558fef932a8f88d3fa7b917c707f0ed91584a4"
  version "0.1.103"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
