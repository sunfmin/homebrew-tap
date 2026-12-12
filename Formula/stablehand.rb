class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.127/stablehand-0.1.127-macos-universal.tar.gz"
  sha256 "aac7b8ed3b3d5a37ba16e26f87a518fc6e379a36ef386c3d0d9d737e0b312fc6"
  version "0.1.127"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
