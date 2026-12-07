class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.96/stablehand-0.1.96-macos-universal.tar.gz"
  sha256 "ef8cb7c880225c0c7bf4ab70727df8d23335f37fbc75ff9111f3576a025436b6"
  version "0.1.96"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
