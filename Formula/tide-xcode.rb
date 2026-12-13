class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.8/tide-xcode-0.1.8-macos-arm64.tar.gz"
  sha256 "2ad6a2fc04906876a1a3461c8adaa37fa8ce310669bc232f9a762def4b23a576"
  version "0.1.8"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
