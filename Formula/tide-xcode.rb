class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.2/tide-xcode-0.1.2-macos-arm64.tar.gz"
  sha256 "a485df1a68f00b6fc97847699e1bee9f58d58d224b360dc45c9f6a5c0427b833"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
