class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.22/moonlight-0.1.22-macos-arm64.tar.gz"
  sha256 "a247781af18071ddda2f54638586ebfeab8526c1bde10d8d30dd4e0bcd3b383a"
  version "0.1.22"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
