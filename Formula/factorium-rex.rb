class FactoriumRex < Formula
  # audience: agent
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.11/factorium-rex-0.1.11-macos-arm64.tar.gz"
  sha256 "4d7a4a2c20469d554350910c53a29d1a5b49b1de8f03da4dfefa41f078e9d433"
  version "0.1.11"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
