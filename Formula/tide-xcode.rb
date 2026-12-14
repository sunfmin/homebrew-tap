class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.19/tide-xcode-0.1.19-macos-arm64.tar.gz"
  sha256 "c966b2da8c7f7e7b6c1c8a2729f2cd46330a34bd556a6ac340f22a8ac250db76"
  version "0.1.19"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
