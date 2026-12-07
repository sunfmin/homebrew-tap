class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.90/stablehand-0.1.90-macos-universal.tar.gz"
  sha256 "97d50bffb94e9bb1f50875cc57e9acacb6322c6e5b8bae1edd3bd1601e5eae96"
  version "0.1.90"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
