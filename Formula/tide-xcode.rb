class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.5/tide-xcode-0.1.5-macos-arm64.tar.gz"
  sha256 "a8e3036e4f5392c268366bd467a181cb522095a169296fb10e4b674023273dc7"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
