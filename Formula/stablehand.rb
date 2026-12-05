class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.57/stablehand-0.1.57-macos-universal.tar.gz"
  sha256 "05ecb8074f096e5dd3f6c4db45edd8016b4cb9a1c5ff7673f79dc0ead6802c15"
  version "0.1.57"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
