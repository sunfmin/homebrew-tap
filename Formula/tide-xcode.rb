class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.15/tide-xcode-0.1.15-macos-arm64.tar.gz"
  sha256 "ae40ac08673ae086ba8daaa3c5c1448d7e4855c73fa36ae41648cdf72904d90d"
  version "0.1.15"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
