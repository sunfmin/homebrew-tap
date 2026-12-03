class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.40/stablehand-0.1.40-macos-universal.tar.gz"
  sha256 "fee6d659394b6cc8841952e436933b8cfdaa8b538a7d3bcee9ad621a42c8ab39"
  version "0.1.40"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
