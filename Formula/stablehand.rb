class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.63/stablehand-0.1.63-macos-universal.tar.gz"
  sha256 "f0fc6f180823578f7366107cf020ecf29990735ddc1f211641ff66bb9ac08101"
  version "0.1.63"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
