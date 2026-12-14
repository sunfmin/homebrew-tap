class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-rex commands, the Rex server workspace and terminal backend for factorium.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.13/factorium-rex-0.1.13-macos-arm64.tar.gz"
  sha256 "d8dce0721b15bb6ee92a291102d890e87c99699a1c4e5ce058ad778c5098497a"
  version "0.1.13"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
