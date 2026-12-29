class Moonlight < Formula
  # audience: agent
  # agent-when: Use when showing the owner app screens to review, reading their notes or approvals, or opening live screens (现场).
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.46/moonlight-0.1.46-macos-arm64.tar.gz"
  sha256 "1425d76891133149319ea81bb42212e4242d8bddac439e8d444fa56baef15c30"
  version "0.1.46"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
