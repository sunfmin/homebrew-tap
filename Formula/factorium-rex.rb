class FactoriumRex < Formula
  # audience: agent
  desc "Gives factorium's workers Rex server workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-rex"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-rex-v0.1.12/factorium-rex-0.1.12-macos-arm64.tar.gz"
  sha256 "ac5e501bdd3ea3ebc6dde2fe8ccdc70623c67d7a788dc98d6db843d7a47ea589"
  version "0.1.12"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-rex"
  end

  test do
    assert_equal "factorium-rex #{version}", shell_output("#{bin}/factorium-rex --version").strip
  end
end
