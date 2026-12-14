class FactoriumOrca < Formula
  # audience: agent
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.5/factorium-orca-0.1.5-macos-arm64.tar.gz"
  sha256 "b9107c5eaf7556710381c02af2ee67039656f77a59e80582cdc1d3a1fc042854"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
