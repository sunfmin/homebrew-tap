class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.3/tide-xcode-0.1.3-macos-arm64.tar.gz"
  sha256 "5dd04efbe483b64585c3d406f4271488805b4ad27393fa444767b479c90b4935"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
