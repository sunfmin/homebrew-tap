class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-rex commands, the Rex server workspace and terminal backend for factorium.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.14/factorium-rex-0.1.14-macos-arm64.tar.gz"
  sha256 "317c0c1540853a3405e844a040f17943ea065d4bd022a8fa32c71e69495db82d"
  version "0.1.14"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
