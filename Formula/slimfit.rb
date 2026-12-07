class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.127/slimfit-0.1.127-macos-universal.tar.gz"
  sha256 "2efd5c5dac70e3124bbbcecab1d25ea5d9511ac6ee9e123715d8e543634c6e0e"
  version "0.1.127"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
