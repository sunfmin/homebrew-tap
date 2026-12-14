class FactoriumRex < Formula
  # audience: agent
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.10/factorium-rex-0.1.10-macos-arm64.tar.gz"
  sha256 "9d0048d15d9d849a7a25ab90b45b6909a653460c08ba825343b8092493f92718"
  version "0.1.10"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
