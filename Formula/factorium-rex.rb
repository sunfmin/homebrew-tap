class FactoriumRex < Formula
  # audience: agent
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.9/factorium-rex-0.1.9-macos-arm64.tar.gz"
  sha256 "71673023d2166c57c8a126a45e24a17cea7f72c9486be82b6dfd67b3068f4600"
  version "0.1.9"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
