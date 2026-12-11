class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.122/stablehand-0.1.122-macos-universal.tar.gz"
  sha256 "b6825a94623f12d288414c2d9b720132372daae08b75c5f163fd679528ebadac"
  version "0.1.122"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
