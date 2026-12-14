class FactoriumOrca < Formula
  # audience: agent
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.6/factorium-orca-0.1.6-macos-arm64.tar.gz"
  sha256 "255f429f393dc86f7a0c63ea7df5e382ff70bfaacb9316261ac8a9d62a79a525"
  version "0.1.6"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
