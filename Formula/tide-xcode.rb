class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.14/tide-xcode-0.1.14-macos-arm64.tar.gz"
  sha256 "8b70a293ac9975af5be74595f3ba1a8cf0bbc07c4f74139219aa5d5189905584"
  version "0.1.14"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
