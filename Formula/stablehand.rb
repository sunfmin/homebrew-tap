class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.82/stablehand-0.1.82-macos-universal.tar.gz"
  sha256 "c2a9c07cf1c742cb7afc7a3eb4e063bef857c760613ca811c69df9cd10fbfe62"
  version "0.1.82"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
