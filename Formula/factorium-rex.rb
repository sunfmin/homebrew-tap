class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-rex commands, the Rex server workspace and terminal backend for factorium.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.19/factorium-rex-0.1.19-macos-arm64.tar.gz"
  sha256 "0501294f4f4bcf431fb5729a463670cfc0cd96bf4cb1643e9c69c782748fa54e"
  version "0.1.19"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
