class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.9/tide-xcode-0.1.9-macos-arm64.tar.gz"
  sha256 "2a2cca7873a98f5cb02f787cc8daf4e9bccc0146a867e7ecff41a063d0174aa9"
  version "0.1.9"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
