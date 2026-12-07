class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.142/slimfit-0.1.142-macos-universal.tar.gz"
  sha256 "c37f61b0965f82129be8f06576440f4e646616610b4111f24e8e9037fbce656a"
  version "0.1.142"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
