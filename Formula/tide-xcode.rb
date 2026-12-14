class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.23/tide-xcode-0.1.23-macos-arm64.tar.gz"
  sha256 "2f47205f9580927b9a93c79a13c27b8ac021ca741030d1a668d7da7b8cfd399e"
  version "0.1.23"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
