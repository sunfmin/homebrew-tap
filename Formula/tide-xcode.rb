class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.20/tide-xcode-0.1.20-macos-arm64.tar.gz"
  sha256 "a4aa1510fe6bd2e42c948c3ffcc950f702b233d506decb75c1bb6ea9b09cee67"
  version "0.1.20"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
