class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.17/moonlight-0.1.17-macos-arm64.tar.gz"
  sha256 "ab73e844cd44c44d3547775628a2c81fc148df48bbb1d1af11596643dd2ed4ab"
  version "0.1.17"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
