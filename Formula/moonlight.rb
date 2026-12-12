class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.0/moonlight-0.1.0-macos-arm64.tar.gz"
  sha256 "35c49f8d380e57e42bbf6316f88f0f5d330d128755cf644981f7c3ffd47cc074"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
