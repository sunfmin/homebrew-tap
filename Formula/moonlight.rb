class Moonlight < Formula
  desc "moonlight"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.12/moonlight-0.1.12-macos-arm64.tar.gz"
  sha256 "bbcc7a998b50c03367b9a70b757a4febef34f7fadc1b8a57d4cd7b2a9bdd2bc8"
  version "0.1.12"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
