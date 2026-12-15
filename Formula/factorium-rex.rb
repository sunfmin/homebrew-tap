class FactoriumRex < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-rex commands, the Rex server workspace and terminal backend for factorium.
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.20/factorium-rex-0.1.20-macos-arm64.tar.gz"
  sha256 "3f05f32d5a12c5e73645d1505c8ce141bc8c765f8c3e8170bca758ea6bb4b1b8"
  version "0.1.20"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
