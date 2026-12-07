class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.87/stablehand-0.1.87-macos-universal.tar.gz"
  sha256 "89f967d9999f67bbda1e0cfb5eabe2e62c39635d074cae06c557a7d32c021e19"
  version "0.1.87"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
