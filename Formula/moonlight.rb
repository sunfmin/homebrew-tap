class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.20/moonlight-0.1.20-macos-arm64.tar.gz"
  sha256 "1c028128240e0dc1c7d549beafbc8c59225e46a7a15f0745262bf0ae6a28012c"
  version "0.1.20"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
