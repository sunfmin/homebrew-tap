class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.25/tide-xcode-0.1.25-macos-arm64.tar.gz"
  sha256 "d28e2f25cd96e08d292fcb01ee7e2ddeac831a608ac7f20541bb7eb101fc1087"
  version "0.1.25"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
