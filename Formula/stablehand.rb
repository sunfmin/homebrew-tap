class Stablehand < Formula
  desc "One home for agent engine accounts: their logins and usage windows"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.88/stablehand-0.1.88-macos-universal.tar.gz"
  sha256 "57adf60602223daaeaa0779d0e325e3d62f0cd406581f0c5bf0c7bfe2ade4775"
  version "0.1.88"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
