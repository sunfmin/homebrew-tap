class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.1/tide-xcode-0.1.1-macos-arm64.tar.gz"
  sha256 "7fdffba1458f7811f26436d574d4f050886c28214613de8339be5e62e1c3c00a"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
