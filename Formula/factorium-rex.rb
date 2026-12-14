class FactoriumRex < Formula
  # audience: agent
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.8/factorium-rex-0.1.8-macos-arm64.tar.gz"
  sha256 "056f2b6a5a34f184dba6c3e7048891bfa142e277be8aa8de53d6a50ae546fb4b"
  version "0.1.8"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
