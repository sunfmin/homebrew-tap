class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.45/stablehand-0.1.45-macos-universal.tar.gz"
  sha256 "5181685efb454cd8098d4de10d8a4c4dba72bff3c25d9039afb03ab504c70d42"
  version "0.1.45"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
