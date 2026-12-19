class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.19/factorium-orca-0.1.19-macos-arm64.tar.gz"
  sha256 "51f534cd72e297b0129c074e3d8d97d8513f2b0ee7c4cca75b49fe7499672aea"
  version "0.1.19"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
