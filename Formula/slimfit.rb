class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.155/slimfit-0.1.155-macos-universal.tar.gz"
  sha256 "17b00135a2a3b951cfeff0e0376793dc3d52a07622f0459afd913539115ece5b"
  version "0.1.155"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
