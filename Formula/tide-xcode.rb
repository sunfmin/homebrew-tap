class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.16/tide-xcode-0.1.16-macos-arm64.tar.gz"
  sha256 "ce19d8a19fa9d687d39aa0b321b45af6920c4392bf09eb6728c34e5005fcd2b0"
  version "0.1.16"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
