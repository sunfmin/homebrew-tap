class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.24/moonlight-0.1.24-macos-arm64.tar.gz"
  sha256 "e325c32caa12e115ea8bc2df242f9e810c7f1fdfd5823145b92a9511f50c498b"
  version "0.1.24"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
