class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.131/stablehand-0.1.131-macos-universal.tar.gz"
  sha256 "2b9fa24b37758d995845d42821130a0e2a221526ba6c3178be5a6aa752773977"
  version "0.1.131"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
