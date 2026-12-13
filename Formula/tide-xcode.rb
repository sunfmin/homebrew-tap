class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.7/tide-xcode-0.1.7-macos-arm64.tar.gz"
  sha256 "9668cd924a480ded82e2eefc4ce928d0d47346c42fbd9b1829c9b4a95ea09ea5"
  version "0.1.7"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
