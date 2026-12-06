class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.74/stablehand-0.1.74-macos-universal.tar.gz"
  sha256 "4fa39a69ea18606992c477477f4f9799d0419d9fc34795c08e634413a136d995"
  version "0.1.74"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
