class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.18/tide-xcode-0.1.18-macos-arm64.tar.gz"
  sha256 "41d3a1c0e53f753ff5d490a3cfb5395bf68a16cac98aaa6f97ec2eea23a3fe0b"
  version "0.1.18"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
