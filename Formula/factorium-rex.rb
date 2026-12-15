class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-rex commands, the Rex server workspace and terminal backend for factorium.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.17/factorium-rex-0.1.17-macos-arm64.tar.gz"
  sha256 "4ba9c6222f3acd89b89c5bfe3dfc52577321fcd040c736ef404a7440f40c8262"
  version "0.1.17"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
