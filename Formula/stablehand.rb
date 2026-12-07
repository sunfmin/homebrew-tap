class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.85/stablehand-0.1.85-macos-universal.tar.gz"
  sha256 "bf185ea46deb96baf4904e646e391060b209e3017b6c6179d734f34d3c52c54c"
  version "0.1.85"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
