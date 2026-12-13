class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.10/tide-xcode-0.1.10-macos-arm64.tar.gz"
  sha256 "5eb01c564b9069273a1588c9a5f2b1d14a5de3c851421d87f5bc90065cd62d72"
  version "0.1.10"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
