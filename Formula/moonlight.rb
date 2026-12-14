class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.14/moonlight-0.1.14-macos-arm64.tar.gz"
  sha256 "3466d8cc17926dbefaa1af593a063964695f522bfadd183d085375c314038038"
  version "0.1.14"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
