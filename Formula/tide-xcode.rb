class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.24/tide-xcode-0.1.24-macos-arm64.tar.gz"
  sha256 "e8a594b5e85e228cddf9521e4cd71437c16afd6340c795ab5ddc36c5da1e6c4d"
  version "0.1.24"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
