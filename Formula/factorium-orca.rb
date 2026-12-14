class FactoriumOrca < Formula
  # audience: agent
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.8/factorium-orca-0.1.8-macos-arm64.tar.gz"
  sha256 "313002d2f1df717802ef32eb9fa09423f5d98104472dba4949304bc066ac2268"
  version "0.1.8"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
