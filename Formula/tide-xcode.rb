class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.0/tide-xcode-0.1.0-macos-arm64.tar.gz"
  sha256 "ca00abebae178d9c76f711c35a2a51d83a3293854855af0b7a36abd3725e31b8"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
