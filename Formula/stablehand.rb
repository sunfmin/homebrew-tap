class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.100/stablehand-0.1.100-macos-universal.tar.gz"
  sha256 "bd1c0403fafbb38bf0435d18385b5adf413c59beafc2e64ac80704ad6b298847"
  version "0.1.100"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
