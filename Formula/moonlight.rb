class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.16/moonlight-0.1.16-macos-arm64.tar.gz"
  sha256 "ef7605aa0c123d781faf2ccc1c7bf979f7e4f1e106492150b7f3f022c282937b"
  version "0.1.16"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
