class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.11/tide-xcode-0.1.11-macos-arm64.tar.gz"
  sha256 "07db7eb62780ac31c059695714b81dda409357ebce9e4718dc9a532f1ee646b8"
  version "0.1.11"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
