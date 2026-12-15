class Moonlight < Formula
  # audience: agent
  # agent-when: Use when the user names Moonlight, the browser page where they review an app's screenshots and drive its live screens (现场), or says that page won't open, shows no 现场 or can't take notes (不能标注); or when a task puts PNGs or captures on it, starts its server, reads or answers the notes and approvals left there, asks the owner to approve a screen or flow, or follows a context copied from it (复制上下文).
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.27/moonlight-0.1.27-macos-arm64.tar.gz"
  sha256 "03e9e20779dece698f767efa036a01f60a1e1785bfd26b9025360a6e6f5c6e3f"
  version "0.1.27"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
