class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.4/tide-xcode-0.1.4-macos-arm64.tar.gz"
  sha256 "fc2f28de4bf4d25a033fbdbd14483b1cd992e493577d586de167e541f3a7f588"
  version "0.1.4"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
