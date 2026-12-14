class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.21/tide-xcode-0.1.21-macos-arm64.tar.gz"
  sha256 "fcdb5a175a8c2a5f9b333b39b44ef92c51013cbd6d6124a423ccdd6b40fa73fd"
  version "0.1.21"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
