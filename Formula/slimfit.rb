class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.156/slimfit-0.1.156-macos-universal.tar.gz"
  sha256 "e700ceebdd8210173a510274299921a2844a9bd184a1d18eb7bb3d71908e7bb9"
  version "0.1.156"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
