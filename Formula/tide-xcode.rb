class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.13/tide-xcode-0.1.13-macos-arm64.tar.gz"
  sha256 "166d96fe9ff5c6d5fd69e263e770617b9e326cfcb4bbe198c022fa6d2f0bf5b2"
  version "0.1.13"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
