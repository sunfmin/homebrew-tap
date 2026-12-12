class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.126/stablehand-0.1.126-macos-universal.tar.gz"
  sha256 "54a8edfa96bf1c0f858ea013d6361984b4f4e05f98f3f8e48e7b33805bacfb86"
  version "0.1.126"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
