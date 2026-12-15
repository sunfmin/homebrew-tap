class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.23/moonlight-0.1.23-macos-arm64.tar.gz"
  sha256 "2c43ed621c69ebdf267c7bfc20ee95902e54706b1194d6ec3d15877ed663eb8a"
  version "0.1.23"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
