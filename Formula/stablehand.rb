class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.71/stablehand-0.1.71-macos-universal.tar.gz"
  sha256 "533137661dce4effd7eeb9598175b8853695a170945b373fc55c4b7a05fb18f7"
  version "0.1.71"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
