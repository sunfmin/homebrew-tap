class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.56/stablehand-0.1.56-macos-universal.tar.gz"
  sha256 "7e48d577a1fdba681ddd69eb2cfce6bc63603dee94335ba5741d3d86a88bb49e"
  version "0.1.56"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
