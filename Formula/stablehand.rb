class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.42/stablehand-0.1.42-macos-universal.tar.gz"
  sha256 "91e7fb22c4981a1233274c8a99c025dfe7856fcb653463e44ca050f3f6758418"
  version "0.1.42"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
