class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.130/slimfit-0.1.130-macos-universal.tar.gz"
  sha256 "935d30aa2157c575cb800e79983174f0423bf5d2416fd7537a24928b8c7ace4a"
  version "0.1.130"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
