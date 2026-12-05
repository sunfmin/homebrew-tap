class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.53/stablehand-0.1.53-macos-universal.tar.gz"
  sha256 "b5f0757f8177f0f9627988c6ef0fd09146452972ca1881eb49b24a80449ee73e"
  version "0.1.53"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
