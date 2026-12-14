class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.22/tide-xcode-0.1.22-macos-arm64.tar.gz"
  sha256 "1a55645a73c608d53844023b2bfed207a0106906d28fec3d428cc9611655752c"
  version "0.1.22"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
